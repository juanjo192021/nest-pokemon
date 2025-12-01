import { Module } from '@nestjs/common';
import { PokemonService } from './pokemon.service';
import { PokemonController } from './pokemon.controller';
import { MongooseModule } from '@nestjs/mongoose';
import { Pokemon, PokemonSchema } from './entities/pokemon.entity';

@Module({
  controllers: [PokemonController],
  providers: [PokemonService],
  imports: [
    MongooseModule.forFeature([
      {
        name: Pokemon.name, // Utilizamos el name de la clase Pokemon
        schema: PokemonSchema, // Utilizamos el esquema generado
      },
    ]),
  ],
  exports: [MongooseModule],
})
export class PokemonModule {}
