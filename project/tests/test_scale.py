import sys, unittest
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "tools"))
import scale


class TestScale(unittest.TestCase):
    """The worked table in labs/12-analog-level-and-pid.md."""
    R = (6400, 32000, 0, 15)

    def test_lab_table(self):
        self.assertAlmostEqual(scale.scale(6400, *self.R), 0.0)
        self.assertAlmostEqual(scale.scale(19200, *self.R), 7.5)
        self.assertAlmostEqual(scale.scale(32000, *self.R), 15.0)
        self.assertAlmostEqual(scale.scale(3200, *self.R), -1.875)

    def test_round_trip(self):
        self.assertAlmostEqual(scale.unscale(6.0, *self.R), 16640.0)
        self.assertAlmostEqual(scale.scale(scale.unscale(9.25, *self.R), *self.R), 9.25)

    def test_zero_span_rejected(self):
        with self.assertRaises(ValueError):
            scale.scale(1, 5, 5, 0, 15)


if __name__ == "__main__":
    unittest.main()
