import unittest
def gray(x):return x^(x>>1)
class GrayTest(unittest.TestCase):
    def test_wrap(self):
        for width in range(3,9):
            for i in range(2**width):
                self.assertEqual((gray(i)^gray((i+1)%(2**width))).bit_count(),1)
    def test_full(self):
        for aw in range(2,7):
            for read in range(2**(aw+1)):
                write=(read+(1<<aw))%(1<<(aw+1))
                self.assertEqual(gray(write),gray(read)^(3<<(aw-1)))
if __name__=="__main__":unittest.main()
