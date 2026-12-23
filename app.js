const heading=document.querySelector("#heading");
const navItems=document.querySelectorAll(".nav");
const titles={terminal:"Terminal workspace",servers:"Server access",tools:"Maintenance toolkit"};
navItems.forEach(item=>item.addEventListener("click",()=>{
 navItems.forEach(nav=>nav.classList.remove("active"));item.classList.add("active");
 heading.textContent=titles[item.dataset.view]||titles.terminal;
 const target=item.dataset.view==="terminal"?"terminal-view":item.dataset.view==="servers"?"servers-view":"tools-view";
 document.getElementById(target)?.scrollIntoView({behavior:"smooth",block:"center"});
}));
const terminal=document.querySelector(".terminal-frame iframe");
document.querySelector("#reload").addEventListener("click",()=>{terminal.src="http://localhost:7681";});
document.querySelector("#open-terminal").addEventListener("click",()=>window.open("http://localhost:7681","_blank","noopener"));
document.querySelector("#help").addEventListener("click",()=>alert("Start Portal OS with: docker compose up --build -d\nThen reload the terminal panel. Use SSH from the Debian shell to connect to your servers."));