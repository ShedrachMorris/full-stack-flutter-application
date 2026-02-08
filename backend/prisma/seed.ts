import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function main() {
    const cars = [
        {
            id: 1,
            model: 'Tesla Model S ',
            description: 'The Model S Plaid is engineered as the ultimate high-performance sedan. It features a tri-motor permanent magnet drivetrain producing a staggering 1,020 peak horsepower, enabling it to shatter typical supercar performance metrics. Its exterior boasts a drag coefficient of just 0.208 Cd, the lowest of any production car, aiding in high-speed stability and efficiency. Inside, the cabin is anchored by a 17-inch cinematic tilt-screen and a secondary 8-inch rear display for passenger entertainment.',
        },
        {
            id: 2,
            model: 'Tesla Model 3',
            description: 'The latest Model 3, internally known as "Highland," brings significant refinements in noise insulation, ride quality, and interior materials. This iteration features 360-degree acoustic glass and upgraded suspension bushings to create a "whisper-quiet" cabin experience. The dashboard has replaced traditional stalks with steering wheel buttons and a 15.4-inch central touchscreen that manages everything from gear selection to climate control.',
        },
        {
            id: 3,
            model: 'Tesla Cybertruck',
            description: 'The Cybertruck is a purpose-built utility vehicle featuring a cold-rolled Ultra-Hard 30X Stainless-Steel exoskeleton designed to eliminate dents and long-term corrosion. It utilizes a revolutionary steer-by-wire system and 4-wheel steering, giving this massive truck a tighter turning radius than most sedans. The "Beast" configuration uses a tri-motor setup for extreme towing and speed.',
        },
        {
            id: 4,
            model: 'Tesla Model Y',
            description: 'The Model Y is the world best selling electric SUV, combining a high seating position with massive interior volume. The upcoming Juniper refresh integrates a full-width LED light bar and upgraded interior textiles to replace hard plastics. Its structural battery pack enhances safety and rigidity, while the optional third-row seating allows to carry up to seven passengers.',
        },
    ];

//Use a transaction to perform all upserts in a single database round-trip to improve performance

    const result = await prisma.$transaction(
        cars.map((car) =>
            prisma.car.upsert({
                where: { id: car.id },
                update: {
                    model: car.model,
                    description: car.description,
                },
                create: {
                    id: car.id,
                    model: car.model,
                    description: car.description,
                },
            })
        )
    );  
}

main()
    .catch((e) => {
        console.error(e);
        process.exit(1);
    })
    .finally(async () => {
        await prisma.$disconnect();
    });
