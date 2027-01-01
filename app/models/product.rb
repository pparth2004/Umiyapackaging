# Read-only static product catalog for Shree Umiya Packaging.
# No database table is required until dynamic catalog management is needed.
class Product
  attr_reader :slug, :name, :category, :short_description, :description,
              :image, :image_alt, :features, :applications, :specifications

  def initialize(slug:, name:, category:, short_description:, description:,
                 image:, image_alt:, features:, applications:, specifications:)
    @slug = slug
    @name = name
    @category = category
    @short_description = short_description
    @description = description
    @image = image
    @image_alt = image_alt
    @features = features.freeze
    @applications = applications.freeze
    @specifications = specifications.freeze
    freeze
  end

  def to_param
    slug
  end

  CATALOG = [
    new(
      slug: "corrugated-boxes",
      name: "Corrugated Boxes",
      category: "Industrial Shipping",
      short_description: "Heavy-duty 3-ply and 5-ply corrugated shipping cartons engineered for superior load-bearing strength and safe transit.",
      description: "Our corrugated boxes are manufactured from mill-sourced kraft paper with consistent fluting profiles to protect goods across warehousing, stacking, and long-distance distribution. Available in standard brown kraft and custom-printed configurations tailored to your product weight and transit requirements.",
      image: "product_corrugated_boxes.jpg",
      image_alt: "Stacked heavy-duty brown kraft 3-ply and 5-ply corrugated shipping boxes",
      features: [
        "High load-bearing and stacking compression strength",
        "Available in 3-ply, 5-ply, and custom multi-ply constructions",
        "Lightweight structure that helps optimize freight costs",
        "Moisture-resistant kraft liner options",
        "Custom sizing, branding, and pin-stitched or glued joints"
      ],
      applications: [
        "Industrial machinery and engineering components",
        "E-commerce fulfillment and logistics shipping",
        "FMCG bulk outer cartons",
        "Electronics, appliances, and hardware transport"
      ],
      specifications: {
        "Construction" => "3-Ply / 5-Ply (custom ply on request)",
        "Material" => "Virgin & semi-kraft mill-grade paper",
        "Joint Type" => "Pin-stitched or adhesive pasted",
        "Printing" => "Custom brand & handling-mark printing available",
        "Sizing" => "Made to customer dimensions"
      }
    ),
    new(
      slug: "die-cut-boxes",
      name: "Die Cut Boxes",
      category: "Custom Structural",
      short_description: "Precision die-punched boxes and mailer cartons crafted to exact contours for secure fit and crisp unboxing.",
      description: "Designed using accurate die-punching tooling, our die cut boxes eliminate wasted space and reduce the need for excessive void fill. They offer clean locking flaps, reliable cushioning, and a neat structural presentation ideal for specialized industrial parts, retail kits, and e-commerce mailers.",
      image: "product_die_cut_boxes.jpg",
      image_alt: "Precision custom die-cut corrugated mailer boxes open and closed",
      features: [
        "Exact dimensional accuracy via in-house die-punching",
        "Self-locking and tuck-flap designs requiring minimal tape",
        "Clean crease lines for rapid assembly on packing lines",
        "Available in natural kraft and white-top board finishes",
        "Supports internal partitions and product inserts"
      ],
      applications: [
        "E-commerce subscription and direct-to-consumer mailers",
        "Precision automotive and electrical assemblies",
        "Kitchenware, ceramics, and fragile retail products",
        "Pizza and takeaway food cartons (material spec on request)"
      ],
      specifications: {
        "Forming" => "Precision die-punched corrugated board",
        "Finish" => "Natural kraft, white-top, or laminated",
        "Closure" => "Self-locking / tuck-end / custom flap",
        "Inserts" => "Custom slotted dividers and pads available",
        "Order Type" => "Custom tooling & dimensions per project"
      }
    ),
    new(
      slug: "duplex-boxes",
      name: "Duplex Boxes",
      category: "Printed Retail",
      short_description: "High-finish offset-printed duplex board cartons combining structural rigidity with strong retail shelf appeal.",
      description: "Our duplex boxes pair crisp multi-colour offset printing with durable laminated board backing, delivering vivid brand reproduction alongside dependable protection. Produced in-house across printing, film lamination, pasting, and die-punching stages for consistent finish quality.",
      image: "product_duplex_boxes.svg",
      image_alt: "Premium offset-printed duplex paperboard retail boxes with satin lamination",
      features: [
        "Multi-colour offset printing (4, 5, and 6-colour with inline UV options)",
        "Gloss and matte protective film lamination finishes",
        "Sheet-to-board pasting for added strength where required",
        "Sharp folding creases and clean die-cut edges",
        "Consistent colour accuracy across repeat production runs"
      ],
      applications: [
        "Consumer electronics and electrical accessories",
        "Household, kitchenware, and hardware retail packs",
        "Footwear, apparel, and lifestyle products",
        "Pharmaceutical and personal care secondary cartons"
      ],
      specifications: {
        "Printing" => "Multi-colour offset (inline UV available)",
        "Surface Finish" => "Gloss or matte film lamination",
        "Board Pairing" => "Duplex board (optional corrugated flute backing)",
        "Cutting" => "In-house die-punching & creasing",
        "Customization" => "Dimensions, artwork, and finish per specification"
      }
    ),
    new(
      slug: "corrugated-rolls",
      name: "Corrugated Rolls",
      category: "Protective Wrapping",
      short_description: "Flexible kraft corrugated wrapping rolls engineered for cushioning, surface protection, and bulk warehouse packing.",
      description: "Supplied in continuous rolls for effortless cutting and wrapping, our corrugated rolls cushion odd-shaped, delicate, and heavy items against scratches, abrasion, and transit vibration. A dependable, recyclable alternative for high-volume dispatch and industrial warehousing.",
      image: "product_corrugated_rolls.jpg",
      image_alt: "Industrial brown kraft corrugated paper rolls showing flute texture",
      features: [
        "Shock-absorbing fluted surface for transit protection",
        "Flexible wrapping around irregular or cylindrical shapes",
        "Lightweight, easy to cut, and simple to handle on packing floors",
        "Recyclable paper-based protective material",
        "Supplied in bulk roll formats for continuous operations"
      ],
      applications: [
        "Furniture, wooden fixtures, and painted metal surfaces",
        "Pipes, rods, fabricated steel, and automotive spares",
        "Glassware, ceramic, and fragile item interleaving",
        "Warehouse pallet layering and floor protection"
      ],
      specifications: {
        "Format" => "Continuous single-face corrugated rolls",
        "Material" => "Kraft paper from trusted paper mills",
        "Flute Protection" => "Uniform ridge structure for cushioning",
        "Widths & Weights" => "Custom roll widths and GSM as required",
        "Supply" => "Bulk & repeat industrial supply"
      }
    ),
    new(
      slug: "corrugated-sheets",
      name: "Corrugated Sheets",
      category: "Boards & Layering",
      short_description: "Precision-cut flat corrugated boards ideal for layer separation, pallet pads, void stiffening, and custom conversion.",
      description: "Our flat corrugated sheets provide uniform thickness and dependable flat-crush resistance for industrial stacking, pallet separation, and in-house box fabrication. Cut accurately to required lengths and widths on our paper cutting units for fast integration into your packing line.",
      image: "product_corrugated_sheets.svg",
      image_alt: "Stack of flat corrugated cardboard sheets displaying multi-layer edge fluting",
      features: [
        "Clean, square-trimmed edges from precision cutting machines",
        "Consistent flute rigidity across every batch",
        "Ideal for load stabilization and interlayer separation",
        "Available in multiple ply configurations to match load weights",
        "Suitable for downstream printing, pasting, or die-cutting"
      ],
      applications: [
        "Pallet tier sheets and load dividers",
        "Protective interleaving for glass, tile, and sheet metal",
        "Stiffener pads inside flexible pouches and mailers",
        "Custom partition and display fabrication"
      ],
      specifications: {
        "Construction" => "3-Ply / 5-Ply flat boards (custom on request)",
        "Cutting" => "Precision sheet sizing to customer specs",
        "Paper Grade" => "Mill-sourced kraft liners and fluting medium",
        "Stacking" => "Flat, warp-controlled bundles",
        "Supply" => "Custom sheet dimensions & bulk quantities"
      }
    ),
    new(
      slug: "mono-cartons",
      name: "Mono Cartons",
      category: "Folding Cartons",
      short_description: "Crisp, lightweight folding cartons crafted for retail presentation, clean branding, and efficient automated packing.",
      description: "Our mono cartons combine refined print reproduction with clean structural folding geometry for products that demand neat shelf presence and reliable primary or secondary containment. Produced with attentive quality checks on print registration, creasing, and finishing.",
      image: "product_mono_cartons.svg",
      image_alt: "Sleek folding paperboard mono cartons in navy, white, and warm orange accents",
      features: [
        "Sharp offset print detail with protective UV or lamination options",
        "Lightweight single-board folding construction for flat storage",
        "Accurate creasing for smooth manual or machine erection",
        "Custom tuck-end, lock-bottom, and specialty carton styles",
        "Strong visual impact for retail and consumer packaging"
      ],
      applications: [
        "FMCG, personal care, and household goods",
        "Electrical switches, bulbs, and compact accessories",
        "Pharmaceutical and wellness outer cartons",
        "Stationery, gifting, and retail consumer items"
      ],
      specifications: {
        "Style" => "Tuck-end, reverse tuck, lock-bottom & custom",
        "Printing" => "Multi-colour offset with optional inline UV",
        "Finish" => "Matte/gloss lamination or varnish options",
        "Delivery" => "Supplied flat-packed for efficient storage",
        "Customization" => "Full structural and print customization"
      }
    )
  ].freeze

  CATEGORIES = CATALOG.map(&:category).uniq.freeze

  def self.all
    CATALOG
  end

  def self.find(slug)
    CATALOG.find { |product| product.slug == slug.to_s }
  end

  def self.by_category(category)
    return CATALOG if category.blank? || category == "All"

    CATALOG.select { |product| product.category == category }
  end

  def self.names
    CATALOG.map(&:name)
  end
end
