# World Fastest InnoSetup Installer

---

**This version of InnoSetup is licensed for all (unlicensed), even for business use, and if you wish to support me - you're welcome.**<br>
I asked them about possibility of changing or removing the license in forks/modifications:<br>
https://github.com/Wilenty/issrc/blob/main/README.md<br>
and I called them here:<br>
https://github.com/Wilenty/issrc/issues/1<br>
but they not willing to answer.

---

I was inserted about it, because first person ever asked about: "Measuring performance?" (of the InnoSetup):<br>
<img src="https://github.com/user-attachments/assets/bcec79dc-2eef-4db5-a601-c8f96afb5386" /><br>
^: https://groups.google.com/g/innosetup/c/jnnLjeU6QmM/m/eqYzg5U2BQAJ

So, helped to the L. E. Segovia (aka AmySpark), because on the Official InnoSetup Forum no one understood abut what a problem she asked:<br>
<img src="https://github.com/user-attachments/assets/538f5312-8a87-42dc-bd71-f352d99d3547" /><br>
^: https://groups.google.com/g/innosetup/c/jnnLjeU6QmM/m/h3YtFEA7AwAJ

I explained in details what needs to be added and/or changed in which source files to make it working:<br>
<img src="https://github.com/user-attachments/assets/61b72b7b-2da0-4724-8e45-99c00c375123" /><br>
^: https://github.com/Wilenty/amy-lz4/commit/4605ee6678877a09a1d7a2bb9a8bcfc88ade6175

But this person deleted my pull-request:<br>
<img src="https://github.com/user-attachments/assets/56effd9d-ecb4-47f3-9cc5-5c7999adafe3" /><br>
and she used my help (solution) in she's new project by adding ZSTD compression to the InnoSetup even without saying simple "thanks" for the given help.

---

<details><summary> Add Zstandard compression support by amyspark - Pull Request #622 - jrsoftware_issrc </summary>

<img src="https://github.com/user-attachments/assets/1199c167-9476-4527-8041-79fea37f3d30" /><br>
^: https://github.com/jrsoftware/issrc/pull/622

</details>

Three persons worked on adding ZSTD compressor to the InnoSetup:

L. E. Segovia (aka @AmySpark)<br>
<details><summary> L. E. Segovia (aka AmySpark) </summary>

<img src="https://github.com/user-attachments/assets/6cf80fb2-2fcd-45cd-816d-fcd097723753" /><br>
^: https://scholar.google.com/citations?user=nIHsP1MAAAAJ&hl=en

<img src="https://github.com/user-attachments/assets/94d0481d-d40a-4eb9-89d1-c32e5192010a" /><br>
^: https://orcid.org/0000-0002-4892-1461

<img src="https://github.com/user-attachments/assets/148198b6-d2fb-43a1-946c-0c074422b6c5" /><br>
^: https://summerofcode.withgoogle.com/archive/2020/projects/6233717216903168

</details>


@martijnlaan "Inno Setup development | Delphi development | Embarcadero MVP"<br>
<details><summary> martijnlaan </summary>

<img src="https://github.com/user-attachments/assets/9164cbcf-fd6b-4a8a-acee-c431f7423f3a" /><br>
^: https://github.com/martijnlaan

</details>


@jordanrussell<br>
<details><summary> jordanrussell </summary>

<img src="https://github.com/user-attachments/assets/75afdc92-2ae7-4f9e-a179-b95ddc5036fc" /><br>
^: https://github.com/jordanrussell

</details>


<details><summary> and many people watched </summary>

<img src="https://github.com/user-attachments/assets/84988ad6-854f-4072-ae73-c4740399ec7f" /><br>
^: https://github.com/jrsoftware/issrc/pull/626

</details>

None of high qualified persons not noticed that ZSTD does not supports the Solid Compression in the meaning like a 7-ZIP does.<br>
But simple car mechanic (yes I finished second school as a car mechanic) noticed it.

---

Take this simple test: TestZSTD.7z<br>
extract content of this archive in the InnoSetup compiler location: IsIDEfiles.7z<br>
and take the test files from this release, if you can't get any: TestFiles.7z

---

According to previous message of @martijnlaan:<br>
"Make dictionary size unsigned like it is in CLzmaEncProps. Not sure if this requires extra changes (like making extra variables inside islzma.c or islzma_exe.c unsigned). Tried setting a larger dictionary size in my script (after allowing it in Compile.pas) with only limited success: LZMADictionarySize=1670000 (=1.63 GB) works for me but LZMADictionarySize=1680000 does not. With 1670000 the memory usage is conspiciously close to 2 GB (which I don't understand BTW because the table suggests it should be much more?). Maybe it's still a normal memory limit issue (my system has 16 GB of memory) but the problem is that it gives a SZ_ERROR_READ and not a SZ_ERROR_MEM. Additional problem is that I don't know how to debug islzma64.exe and can't test this wth islzma.dll."<br>
^: https://github.com/jrsoftware/issrc/commit/41fd044eb5705582b15e2378752f0692778fb583

So, how can be expected that they can test new compressor properly if they can test already existing compressor they create for millions of people?

He have the time to:<br>
"Remove annoying multiline 'then begin' style."<br>
^: https://github.com/jrsoftware/issrc/commit/cb749717035caa322a5d2b8a3634dd33ff2c9ff8

<details><summary> Pascal begin end style </summary>

"Pascal Programming/Beginning":<br>
https://en.wikibooks.org/wiki/Pascal_Programming/Beginning

"Begin (Statement)":<br>
https://pascal.fandom.com/wiki/Begin_(Statement)

"Example code : Some examples of the begin statement":<br>
https://smartpascal.github.io/help/assets/begin.htm

</details>

But he have no time to deeply test new compression, and (think to) make the InnoSetup faster.

At least:<br>
"ROPS: Finish cleanup. No actual changes."<br>
^: https://github.com/jrsoftware/issrc/commit/c34976f7d107e94d4fce8ac29f72ca33762293d7

(and previous commits of ROPS)

@martijnlaan intentionally, or not, make harder to track changes of Pascal sources for modified (and extended) versions of InnoSetup.

Check this simple test in both versions (standard and extended): Lorem-ipsum.iss

So, in my opinion it's a regression of the InnoSetup Pascal, especially in the modified (extended) versions of InnoSetup.

---
