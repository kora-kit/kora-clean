pub const MAX_PREVIEW_SIDE: u32 = 256;
const SHARPNESS_GRID: usize = 96;
const FLAT_SPREAD: f64 = 2.0;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum PixelLayout {
    Grey,
    Rgb,
    Rgba,
}

impl PixelLayout {
    fn channels(self) -> usize {
        match self {
            Self::Grey => 1,
            Self::Rgb => 3,
            Self::Rgba => 4,
        }
    }
}

#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Preview {
    pub width: u32,
    pub height: u32,
    pub layout: PixelLayout,
    pub pixels: Vec<u8>,
}

pub(crate) enum PreviewCheck {
    Valid,
    TooLarge,
    Undecodable,
}

pub(crate) struct Grey {
    width: usize,
    height: usize,
    values: Vec<f64>,
}

impl Preview {
    pub(crate) fn check(&self) -> PreviewCheck {
        if self.width > MAX_PREVIEW_SIDE || self.height > MAX_PREVIEW_SIDE {
            return PreviewCheck::TooLarge;
        }
        let expected = (self.width as usize)
            .checked_mul(self.height as usize)
            .and_then(|area| area.checked_mul(self.layout.channels()));
        if self.width == 0 || self.height == 0 || expected != Some(self.pixels.len()) {
            return PreviewCheck::Undecodable;
        }
        PreviewCheck::Valid
    }

    pub(crate) fn grey(&self) -> Grey {
        let channels = self.layout.channels();
        let values = self
            .pixels
            .chunks_exact(channels)
            .map(|pixel| match pixel {
                [g] => f64::from(*g),
                [r, g, b, ..] => 0.299 * f64::from(*r) + 0.587 * f64::from(*g) + 0.114 * f64::from(*b),
                _ => 0.0,
            })
            .collect();
        Grey {
            width: self.width as usize,
            height: self.height as usize,
            values,
        }
    }
}

impl Grey {
    fn at(&self, x: usize, y: usize) -> f64 {
        self.values.get(y * self.width + x).copied().unwrap_or(0.0)
    }

    fn resample(&self, width: usize, height: usize) -> Self {
        let mut values = Vec::with_capacity(width * height);
        for ty in 0..height {
            let (y0, y1) = span(ty, height, self.height);
            for tx in 0..width {
                let (x0, x1) = span(tx, width, self.width);
                let mut sum = 0.0;
                for y in y0..y1 {
                    for x in x0..x1 {
                        sum += self.at(x, y);
                    }
                }
                let cells = ((y1 - y0) * (x1 - x0)).max(1);
                values.push(sum / cells as f64);
            }
        }
        Self { width, height, values }
    }

    pub(crate) fn gradient(&self) -> [u8; 8] {
        let small = self.resample(9, 8);
        let mut bits: u64 = 0;
        for y in 0..8 {
            for x in 0..8 {
                bits <<= 1;
                if small.at(x + 1, y) > small.at(x, y) {
                    bits |= 1;
                }
            }
        }
        bits.to_be_bytes()
    }

    pub(crate) fn sharpness(&self) -> Option<f64> {
        let grid = self.resample(SHARPNESS_GRID, SHARPNESS_GRID);
        let mean = grid.values.iter().sum::<f64>() / grid.values.len() as f64;
        let spread = (grid.values.iter().map(|v| (v - mean).powi(2)).sum::<f64>() / grid.values.len() as f64).sqrt();
        if spread < FLAT_SPREAD {
            return None;
        }
        let mut responses = Vec::with_capacity((SHARPNESS_GRID - 2) * (SHARPNESS_GRID - 2));
        for y in 1..SHARPNESS_GRID - 1 {
            for x in 1..SHARPNESS_GRID - 1 {
                responses.push(
                    4.0 * grid.at(x, y) - grid.at(x - 1, y) - grid.at(x + 1, y) - grid.at(x, y - 1) - grid.at(x, y + 1),
                );
            }
        }
        let n = responses.len() as f64;
        let mean = responses.iter().sum::<f64>() / n;
        let variance = responses.iter().map(|r| (r - mean).powi(2)).sum::<f64>() / n;
        variance.is_finite().then_some(variance)
    }
}

fn span(index: usize, target: usize, source: usize) -> (usize, usize) {
    let start = index * source / target;
    let end = ((index + 1) * source).div_ceil(target).max(start + 1).min(source);
    (start.min(source.saturating_sub(1)), end)
}

pub(crate) fn distance(a: &[u8], b: &[u8]) -> u32 {
    if a.len() != b.len() {
        return u32::MAX;
    }
    a.iter().zip(b).map(|(x, y)| (x ^ y).count_ones()).sum()
}
