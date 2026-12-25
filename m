Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227974;
	b=UUCdWlNcWPM6gey44FxSPcHsX6Lyn3MVXLFI3p/Vg+++9QpBMW0hB2ZAcafMBOPlAZv2
	 NGd628gDJN5eyx4tKTNc1E7k59A+LlT2CSAztTOcTt+eW479XZjdu7d+O1uAeUEBx2X6B
	 7BbZ+XNXg+4WtelsfGI5d5rqCW7eY9x3SWbmNVoFHxXEYLu7vX2C3v5BhnxDiPJJb8835
	 5y6K977IfaPUmAlmqseFzn/vpE2gxvwp8fXVZq7DxqmjXKjDRPCHv20szXTISa0UA2WU3
	 9qeUJ7IpV0Plynb1tD57NwHTFf006iPJWvxi2blgLsHjN2f+L5EDCimo9kXNLQXYO1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mgm0rjKWRPZqc8/jWzsUMVbIwOmXoFrqSQzXhrFfvd8=;
	b=cxKpoiEJFFVTOmrjZr8+a8/pdI+Y61YOEEu5+B/c5pACTU9K+TQWl99/t8X50FFaZH8V
	 EzOMQkPGUKByI0yU/lFDtgqIFDDQ0t6HFWTssV7Jo2ZcaiSj4Jp346920VI0pTuSEq1hQ
	 7FGcWXFB4wW4JGy+eCrqD5dHcczczrnQJ7xcIPvjXOZml3XvON9xhSbjEvJJorqVfp8pW
	 ClSJo4TfHIc4QMuS8xwBIAghU9p21RdHRtEBqiEY+SPpp3p6isZRO6U2Ny1j986uRw6v2
	 3OOFIMA2BHI2bWTgXeB+9YnxBBFqtNIwfZ2jg0cjC0uiksg5QQ83USGCXW4VvyYfxGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNe0okRK;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D139A606A323
	for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 19:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D139A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNe0okRK
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so2188916a91.1
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 11:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227973; x=1798832773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mgm0rjKWRPZqc8/jWzsUMVbIwOmXoFrqSQzXhrFfvd8=;
        b=uNe0okRKyHYgYEaYEAs7XsAq4gqPv+iYxV+WPwazUqg3SjO6CoSsGAjGqSYy+sCBiX
         SyUQWp3Zrvku3BWdsbwpgZeAKKiFPkfQ3Yrci6zFjD7ePh0IXD9omuEZSH05zfXe7mif
         Rd9meto5N3xsRV4e4R1ui7WG4pyD/6NW+7yY/Lg+oxWPOpGv8RePxPZCRQsJFgVAoUgH
         y3DGcJ5YI5fkP3bG/4F0ZhBNuidjiI7sCy9RDvn50n3OJRPTGxz7DAhrHZZrVE1ZQsei
         6I5qVQGUq+efMOVFb/vGuM6xOJ02gyJuFvd7k2e5Y/B0YHeBM2FNaVmUH/rNXpceLPBe
         0mgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227973; x=1798832773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mgm0rjKWRPZqc8/jWzsUMVbIwOmXoFrqSQzXhrFfvd8=;
        b=maWxJn+q+Ot4WQ7ozgxPQ6uU7OlRp+zEubf5M1AqFzf1hfIDsXeyU5CF+T+7/O3Sez
         NJ83+A5wB/8H4fqMDvX0o14W2XP79cFZi/NkG9v1if0ajNabHd6Fqns4meBjt8j61fdj
         E0jdGeWzkgJxZcfmHgyvNBe4L/UmAIA+WIuO4CVGxujvQKOPXbyBL4bhAfVe6nI0s6GP
         7nc5ul4GYru/rqRwc+SHVCrhhVHuNRcvNkxb2A9ndBCLBCEcPo5PAIONAHhh5Sw6O2Yz
         GWqXIsNoadmFSB3x0OSH/kucLPk7s1kQx1JPitPswQy0rHhmIPNFXjF1OJ7BWMDKKhkb
         gHZg==
X-Forwarded-Encrypted: i=1; AL+hErH/rZLfVuY8ouvYCyVf4rbzA6XG+Be/IVC/1GdHwrbggEAW0ptQ+OGoukMVe6PyfK8dlR1b1KpNLN1hKccWXfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3r2Rw8dZE4Uod/rrjHvO3m2o7f5pecyJuwczOfSi0Z17JHkmn
	VfUowr15+m2COaw/CIB5oIGuvLJyP5CAlkgRh8+wkG6QOYk7YW8ticlP
X-Gm-Gg: AZFdTZcJaOFcTMFET6rD3uFLh6ZRiKGz/dBz3Zgfgl4ri19X2SSeS6J/W1Y1Rt0Ot3k
	4ecyhbwkkh7DhFPqhuWvTpsw/6jxviFYcocShnJeAac2pNTt2leMgZacx2bVukDNAWV0NbTj25s
	RDAAGLrBYDIEr7CKOm/M5SbjzLCOKLAYaFtpAoV8pxVAndGq3y6Z6p0k5sjFbHY1GskKsmFPJGF
	SUGRSP7OOONzRJYDtxoa0kGUMvU2a2gjtHIR7iGrTlaPO5Ns/TYxX3OQsvHjukDpwSaSQQ2HnQ4
	tNd7q13L8bpYI47MAdFCNkTcHEwsAiN9KXF7z+Va+LunQTOMNp2VJYBYz540y5rh2uK89j2W2kZ
	g4fv6ZvWD3aBfSvV/LZGjrQGAaOBIX+nle8TLbE7VIgQgF0GCMnqAXb08sHcBPJL0d+3lWy9asf
	Hob46bNvOMM1m3dpP18W4qcQmrcmD7AwRjW604fvvywCkb6BZts8H2bUcPEt/CdIFoWYcorr7bJ
	vSzYSVHm88Q8CzucJl+MVR2M2DrUboVEIdhbS3VQT2ch9RPUiWc3xPjqrtPs6ORBspQJ8diJTHw
	I7scQezMJgV4XAV5vJ/jQOPJxqomsffLGPwf9sSJ1sQWHsASOBg4VFKpOr/v8oMahWarrLb9EGr
	BADNhVAolCojuX1tY5ZxyCI1YXnVGsc8UZoV3bzhQv8ZqVQF7YxPZqK24Hw==
X-Received: by 2002:a17:90b:1fc3:b0:3b9:ba42:53a2 with SMTP id 98e67ed59e1d1-3bbbb6b97d9mr10748175a91.43.1798227973073;
        Fri, 25 Dec 2026 11:46:13 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm29101618a91.14.2026.12.25.11.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:46:12 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	martin.lau@linux.dev,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	ihor.solodrai@linux.dev,
	emil@etsalapatis.com,
	a.s.protopopov@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 1/2] libbpf: Adjust jump table entries when linking objects
Date: Fri, 25 Dec 2026 11:44:31 -0800
Message-ID: <20261225194432.406225-2-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225194432.406225-1-priya13swarn@gmail.com>
References: <20261225194432.406225-1-priya13swarn@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With clang 22 and later and -mcpu=v4, a large switch becomes a jump
table in .jumptables and an indirect jump. Each entry of the table is
the offset of a target from the start of its code section, and clang
writes it as a plain number, without a relocation.

The static linker places the sections of the same name from all objects
one after another. It moves the symbols of the jump tables, but not
their entries, so in code that does not start at offset 0 of its output
section the entries point into the code before it, and libbpf refuses
to load the linked object:

  libbpf: map '.jumptables': invalid jump table value 0x48 at offset 128

The modern probe of falco-libs (github.com/falcosecurity/libs at
0815626f9fe8), 176 files linked with bpftool gen object, loads none of
its 206 programs when built with clang 23 and -mcpu=v4. With this patch
all 206 load.

For a relocation in a code section against a jump table, add the offset
of the code section in its output section to each entry of the table,
once per table. An entry with an R_BPF_64_ABS64 relocation against the
code section already gets this offset from the existing code, so a table
with such relocations is left as it is. Objects built with clang 22 and
23 have no relocations in .jumptables.

Fixes: dd3fd3c96559 ("libbpf: support llvm-generated indirect jumps")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 tools/lib/bpf/linker.c | 131 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 123 insertions(+), 8 deletions(-)

diff --git a/tools/lib/bpf/linker.c b/tools/lib/bpf/linker.c
index d537388d495..2505e11e92e 100644
--- a/tools/lib/bpf/linker.c
+++ b/tools/lib/bpf/linker.c
@@ -2209,10 +2209,110 @@ add_sym:
 	return 0;
 }
 
+static bool is_jump_table_sym(struct src_obj *obj, Elf64_Sym *sym)
+{
+	return ELF64_ST_TYPE(sym->st_info) != STT_SECTION &&
+	       sym->st_shndx != SHN_UNDEF && sym->st_shndx < SHN_LORESERVE &&
+	       strcmp(obj->secs[sym->st_shndx].sec_name, JUMPTABLES_SEC) == 0;
+}
+
+/*
+ * Whether some entry of the jump table has an R_BPF_64_ABS64 relocation
+ * against a code section. linker_append_elf_relos() adds the offset of
+ * that section to such an entry itself.
+ */
+static bool jump_table_is_relocated(struct src_obj *obj, Elf64_Sym *sym)
+{
+	struct src_sec *symtab = &obj->secs[obj->symtab_sec_idx];
+	int i, j, n;
+
+	for (i = 1; i < obj->sec_cnt; i++) {
+		struct src_sec *sec = &obj->secs[i];
+		Elf64_Rel *rel;
+
+		if (!is_relo_sec(sec) ||
+		    strcmp(obj->secs[sec->shdr->sh_info].sec_name, JUMPTABLES_SEC) != 0)
+			continue;
+		rel = sec->data->d_buf;
+		n = sec->shdr->sh_size / sec->shdr->sh_entsize;
+		for (j = 0; j < n; j++, rel++) {
+			Elf64_Sym *rsym = symtab->data->d_buf +
+					  sizeof(*rsym) * ELF64_R_SYM(rel->r_info);
+
+			if (rel->r_offset >= sym->st_value &&
+			    rel->r_offset - sym->st_value < sym->st_size &&
+			    ELF64_R_TYPE(rel->r_info) == R_BPF_64_ABS64 &&
+			    ELF64_ST_TYPE(rsym->st_info) == STT_SECTION &&
+			    rsym->st_shndx < SHN_LORESERVE &&
+			    (obj->secs[rsym->st_shndx].shdr->sh_flags & SHF_EXECINSTR))
+				return true;
+		}
+	}
+	return false;
+}
+
+/*
+ * A jump table holds the offsets of its targets from the start of their code
+ * section. Once that section is placed after the code of other objects, add
+ * its offset in the output section to each entry. A table whose entries
+ * have R_BPF_64_ABS64 relocations against the code section gets this from
+ * them.
+ */
+static int linker_fixup_jump_table(struct bpf_linker *linker, struct src_obj *obj,
+				   struct src_sec *code_sec, Elf64_Sym *sym)
+{
+	struct src_sec *jt_sec = &obj->secs[sym->st_shndx];
+	struct dst_sec *dst_jt_sec = &linker->secs[jt_sec->dst_id];
+	size_t i, n = sym->st_size / sizeof(__u64);
+	void *ent;
+	__u64 off;
+
+	if (jt_sec->shdr->sh_type != SHT_PROGBITS || sym->st_size % sizeof(__u64) ||
+	    sym->st_size > jt_sec->shdr->sh_size ||
+	    sym->st_value > jt_sec->shdr->sh_size - sym->st_size) {
+		pr_warn("bad jump table at offset %zu of size %zu in '%s' in %s\n",
+			(size_t)sym->st_value, (size_t)sym->st_size, jt_sec->sec_name,
+			obj->filename);
+		return -EINVAL;
+	}
+	if (!code_sec->dst_off || jump_table_is_relocated(obj, sym))
+		return 0;
+
+	ent = dst_jt_sec->raw_data + jt_sec->dst_off + sym->st_value;
+	for (i = 0; i < n; i++, ent += sizeof(__u64)) {
+		memcpy(&off, ent, sizeof(off));
+		if (linker->swapped_endian)
+			off = bswap_64(off);
+		off += code_sec->dst_off;
+		if (linker->swapped_endian)
+			off = bswap_64(off);
+		memcpy(ent, &off, sizeof(off));
+	}
+	return 0;
+}
+
+static bool has_jump_tables(struct src_obj *obj)
+{
+	int i;
+
+	for (i = 1; i < obj->sec_cnt; i++)
+		if (strcmp(obj->secs[i].sec_name, JUMPTABLES_SEC) == 0)
+			return true;
+	return false;
+}
+
 static int linker_append_elf_relos(struct bpf_linker *linker, struct src_obj *obj)
 {
 	struct src_sec *src_symtab = &obj->secs[obj->symtab_sec_idx];
-	int i, err;
+	bool *jt_fixed = NULL;
+	int i, err = 0;
+
+	if (has_jump_tables(obj)) {
+		jt_fixed = calloc(src_symtab->shdr->sh_size / src_symtab->shdr->sh_entsize,
+				  sizeof(*jt_fixed));
+		if (!jt_fixed)
+			return -ENOMEM;
+	}
 
 	for (i = 1; i < obj->sec_cnt; i++) {
 		struct src_sec *src_sec, *src_linked_sec;
@@ -2232,16 +2332,19 @@ static int linker_append_elf_relos(struct bpf_linker *linker, struct src_obj *ob
 		dst_sec = find_dst_sec_by_name(linker, src_sec->sec_name);
 		if (!dst_sec) {
 			dst_sec = add_dst_sec(linker, src_sec->sec_name);
-			if (!dst_sec)
-				return -ENOMEM;
+			if (!dst_sec) {
+				err = -ENOMEM;
+				goto out;
+			}
 			err = init_sec(linker, dst_sec, src_sec);
 			if (err) {
 				pr_warn("failed to init section '%s'\n", src_sec->sec_name);
-				return err;
+				goto out;
 			}
 		} else if (!secs_match(dst_sec, src_sec)) {
 			pr_warn("sections %s are not compatible\n", src_sec->sec_name);
-			return -EINVAL;
+			err = -EINVAL;
+			goto out;
 		}
 
 		/* shdr->sh_link points to SYMTAB */
@@ -2254,7 +2357,7 @@ static int linker_append_elf_relos(struct bpf_linker *linker, struct src_obj *ob
 		src_sec->dst_id = dst_sec->id;
 		err = extend_sec(linker, dst_sec, src_sec);
 		if (err)
-			return err;
+			goto out;
 
 		src_rel = src_sec->data->d_buf;
 		dst_rel = dst_sec->raw_data + src_sec->dst_off;
@@ -2271,6 +2374,15 @@ static int linker_append_elf_relos(struct bpf_linker *linker, struct src_obj *ob
 			sym_type = ELF64_R_TYPE(src_rel->r_info);
 			dst_rel->r_info = ELF64_R_INFO(dst_sym_idx, sym_type);
 
+			if (jt_fixed && !jt_fixed[src_sym_idx] &&
+			    (src_linked_sec->shdr->sh_flags & SHF_EXECINSTR) &&
+			    is_jump_table_sym(obj, src_sym)) {
+				err = linker_fixup_jump_table(linker, obj, src_linked_sec, src_sym);
+				if (err)
+					goto out;
+				jt_fixed[src_sym_idx] = true;
+			}
+
 			if (ELF64_ST_TYPE(src_sym->st_info) == STT_SECTION) {
 				struct src_sec *sec = &obj->secs[src_sym->st_shndx];
 				struct bpf_insn *insn;
@@ -2312,14 +2424,17 @@ static int linker_append_elf_relos(struct bpf_linker *linker, struct src_obj *ob
 					memcpy(ptr, &off, sizeof(off));
 				} else {
 					pr_warn("relocation against STT_SECTION in non-exec section is not supported!\n");
-					return -EINVAL;
+					err = -EINVAL;
+					goto out;
 				}
 			}
 
 		}
 	}
 
-	return 0;
+out:
+	free(jt_fixed);
+	return err;
 }
 
 static Elf64_Sym *find_sym_by_name(struct src_obj *obj, size_t sec_idx,
-- 
2.53.0

