"""
Shapely 2.x compatibility shim: restore iteration and len() on multipart geometries
(Shapely 1.x behaviour), which FlatCAM relies on all over the code base. Indexing (geom[i]) is NOT restored:
use geom.geoms[i].
Must be imported before any other FlatCAM module.
"""
import shapely
from shapely.geometry.base import BaseMultipartGeometry

if int(shapely.__version__.split('.')[0]) >= 2:
    BaseMultipartGeometry.__iter__ = lambda self: iter(self.geoms)
    # __len__ is safe; __getitem__ is NOT (numpy would then treat multipart geometries as sequences and
    # break shapely's own vectorized functions)
    BaseMultipartGeometry.__len__ = lambda self: len(self.geoms)
