-- Sample data so the site has something to show
-- Prices checked against Los Angeles rental companies in Oct 2026 and set to
-- stay below budget local shops. Packages cost about 10 to 15% less than
-- renting each piece on its own.
USE decor_rental;

-- Logins (both use the password ChangeMe123!)
--   admin@zerowaste.test  -> admin dashboard
--   demo@zerowaste.test   -> returning customer with past rentals (gets the loyalty discount)
-- Change these passwords before you put the site online.
INSERT INTO users (id, name, email, phone, password_hash, role) VALUES
(1, 'Site Admin', 'admin@zerowaste.test', NULL,
 '$2y$10$V7tz9N.Fgv0W4y2julyrEuMrRZVlW5leVF4IaSCvhuxFqxzZoYK.q', 'admin'),
(2, 'Demo Customer', 'demo@zerowaste.test', '818-555-0142',
 '$2y$10$V7tz9N.Fgv0W4y2julyrEuMrRZVlW5leVF4IaSCvhuxFqxzZoYK.q', 'customer');

INSERT INTO categories (id, name, slug) VALUES
  (1, 'Backdrops', 'backdrops'),
  (2, 'Centerpieces and vases', 'centerpieces'),
  (3, 'Linens and place settings', 'linens'),
  (4, 'Candles and lighting', 'lighting'),
  (5, 'Signs and stands', 'signs'),
  (6, 'Arches', 'arches');

INSERT INTO items (id, category_id, name, description, color_name, color_hex, price, quantity) VALUES
  (1, 1, 'Greenery and rose backdrop', '8 by 8 ft faux greenery wall with blush roses on a steel frame. Pretty behind a head table or photo spot.', 'Sage and blush', '#8A9A6B', 95.00, 3),
  (2, 1, 'Blush flower wall', '8 by 8 ft silk flower panel wall. Panels clip together, frame included.', 'Blush', '#E2B4B6', 225.00, 2),
  (3, 1, 'Ivory drape backdrop', 'Sheer chiffon drapes on a 10 ft adjustable stand. Add string lights behind for a soft glow.', 'Ivory', '#EFE7D8', 95.00, 4),
  (4, 2, 'Ribbed amber glass vase', '10 in fluted amber glass vase. Made for dried pampas, wheat, or fall florals.', 'Amber', '#C17F3A', 6.00, 40),
  (5, 2, 'Faux wildflower centerpiece', 'Low stone urn of silk wildflowers in lavender, blush, and cream with trailing greenery.', 'Wildflower', '#B9A0B4', 18.00, 30),
  (6, 4, 'Glass votive set', 'Set of three ribbed clear glass votives with flickering LED tealights.', 'Clear', '#E8DCCB', 5.00, 50),
  (7, 3, 'Ivory round tablecloth', '120 in round cloth. Fits a 60 in round table to the floor.', 'Ivory', '#F3EDE2', 12.00, 60),
  (8, 3, 'Sage gauze runner', '10 ft soft cheesecloth runner with a relaxed, wrinkled look.', 'Sage', '#9CAF88', 8.00, 40),
  (9, 3, 'Gold charger plate', '13 in ivory and gold charger with a vintage scalloped rim. Rent per plate.', 'Ivory gold', '#D8C49A', 1.00, 120),
  (10, 4, 'Warm string lights', '50 ft strand of warm white bulbs. Indoor or outdoor.', 'Warm white', '#F6D88A', 15.00, 10),
  (11, 4, 'Brass taper candle holder', 'Slim brass candlestick with a cream LED taper candle. Rent per holder.', 'Brass', '#B08D57', 3.00, 60),
  (12, 5, 'Welcome sign easel', 'Wooden easel with a blank acrylic sign. Add your own lettering.', 'Natural wood', '#B38B5D', 12.00, 6),
  (13, 5, 'Gold cake stand', '12 in round metal stand.', 'Gold', '#BF9B30', 10.00, 8),
  (14, 6, 'Round floral arch frame', '7 ft round gold metal hoop. Dress it with greenery or florals.', 'Gold', '#C2A15A', 35.00, 4),
  (15, 2, 'Gold riser centerpiece stand', '32 in open gold stand that lifts a floral topper above the table.', 'Gold', '#C9A227', 14.00, 20),
  (16, 3, 'Dusty rose gauze runner', '10 ft soft cheesecloth runner in dusty rose.', 'Dusty rose', '#C99A9E', 8.00, 30),
  (17, 3, 'Blush linen napkin', 'Soft blush napkin. Fold it into a bow or tie a loose knot.', 'Blush', '#E7C3C3', 0.75, 150),
  (18, 3, 'Sage linen napkin', 'Washed linen napkin in sage green.', 'Sage', '#8E9C74', 0.75, 150),
  (19, 3, 'Rust linen napkin', 'Washed linen napkin in warm rust, made for fall tables.', 'Rust', '#B4683A', 0.75, 100),
  (20, 2, 'Clear bud vase', 'Small ribbed glass bud vase for a few stems. Rent per vase.', 'Clear', '#E6E1D8', 1.50, 80),
  (21, 2, 'Dried pampas and wheat bundle', 'Ready to place bundle of dried pampas, wheat, and bunny tails.', 'Wheat', '#D9C4A0', 9.00, 30),
  (22, 3, 'Striped linen tablecloth', '120 in round cloth with cream and sand stripes.', 'Cream stripe', '#E2D3BC', 16.00, 30),
  (23, 4, 'Cordless table lamp', 'Rechargeable lamp with a pleated cream shade. Lasts all night.', 'Cream', '#F1E3C6', 12.00, 20),
  (24, 3, 'Rhinestone napkin ring', 'Sparkly blush rhinestone band for bow napkins.', 'Blush', '#E3C7C4', 0.50, 150),
  (25, 3, 'Woven rattan charger', '13 in natural woven charger. Rent per plate.', 'Natural', '#B98A55', 1.50, 150),
  (26, 3, 'Oatmeal linen runner', '10 ft washed linen runner in a warm oatmeal color.', 'Oatmeal', '#D8CCB8', 8.00, 30),
  (27, 4, 'Amber glass votive', 'Amber glass cup with a flickering LED tealight.', 'Amber', '#C98A3C', 1.00, 80);

INSERT INTO packages (id, name, event_type, description, price, setup_fee, season, color_hex) VALUES
  (1, 'Quince glow', 'Quinceañera', 'Tall gold riser centerpieces, sage gauze runners, ivory and gold chargers, and blush bow napkins with rhinestone rings for 10 tables, plus a greenery and rose backdrop.', 529.00, 150.00, NULL, '#9CAF88'),
  (2, 'Garden wedding', 'Wedding', 'Wildflower centerpieces, brass taper candles, glass votives, striped linen tablecloths, woven chargers, and sage napkins for 10 tables. Add cordless table lamps for the full garden glow.', 549.00, 175.00, NULL, '#8A9A6B'),
  (3, 'Birthday basics', 'Birthday dinner', 'A dusty rose gauze runner, bud vases, brass taper candles, glass votives, woven chargers, and blush napkins for a candlelit dinner table of 12.', 79.00, 60.00, NULL, '#C99A9E'),
  (5, 'Harvest table', 'Fall and holiday dinners', 'Ribbed amber vases with dried pampas and wheat, amber votives, brass taper candles, oatmeal linen runners, rust napkins, and warm string lights for a long table of 12.', 149.00, 90.00, 'Holiday 2026', '#B87333');

INSERT INTO package_items (package_id, item_id, quantity) VALUES
  (1, 1, 1),
  (1, 15, 10),
  (1, 7, 10),
  (1, 8, 10),
  (1, 9, 80),
  (1, 17, 80),
  (1, 24, 80),
  (2, 5, 10),
  (2, 22, 10),
  (2, 25, 80),
  (2, 18, 80),
  (2, 11, 20),
  (2, 6, 10),
  (3, 16, 2),
  (3, 20, 8),
  (3, 11, 6),
  (3, 6, 4),
  (3, 25, 12),
  (3, 17, 12),
  (5, 4, 6),
  (5, 21, 6),
  (5, 27, 12),
  (5, 11, 6),
  (5, 26, 2),
  (5, 19, 12),
  (5, 10, 2);

-- Past rentals for the demo customer, so the reuse counter and loyalty discount have data
INSERT INTO rentals (id, user_id, package_id, event_date, pickup_date, return_date, service, status, subtotal, total_price) VALUES
(1, 2, 3, '2026-08-15', '2026-08-14', '2026-08-16', 'pickup', 'returned', 79.00, 79.00),
(2, 2, NULL, '2026-09-12', '2026-09-11', '2026-09-13', 'pickup', 'returned', 270.00, 270.00);

INSERT INTO rental_items (rental_id, item_id, quantity, unit_price) VALUES
(1, 16, 2, 0), (1, 20, 8, 0), (1, 11, 6, 0), (1, 6, 4, 0), (1, 25, 12, 0), (1, 17, 12, 0),
(2, 7, 10, 9.00), (2, 5, 10, 18.00);
