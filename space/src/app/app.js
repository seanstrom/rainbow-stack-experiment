import { render } from "#cljs/app/app.js"
import { greeting } from "#squint/example.squint.js"
import { say } from "./say.ts"

console.log(render())
console.log(greeting("world"))
console.log(say("yo"))
