Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646149;
	b=B0+5RFQfGSuEjjTdYsMSfZ6OtGx9x6Nf3yMSES3ohBCSBivEa+RjBWR15fUr8yBTk5N5
	 GXZ0KjhYzA/rkeWHv6rxvMzNoC11SLqGdwIjI01poXq1iSGlGeoL/K+p1LG5PNNOq9Pf6
	 FcGaZz4GJ7rX4BS21x3ZmTjLi1XHltxTtuJJp+IteNPHsl/zZXy3xQogbkIBL7kmpeiWW
	 HXcJ20qgxR1Yf9ttve6HN7j7zAAt1cxTB9+y2ezYlNwnMCQya0UMo0qli+/J0xaLzXruS
	 Gy4nJn2SVjp/0p8fgnBqcuB8uHUQ1PcuyQZkmRGAVp/L/TIeZ1IBsD1EA6RedB2dHVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=imJiVQ03jwtZoV1KuWfQ0z77uw9CMa3U6XKYIqnt68U=;
	b=2yBtdzTLAXpeKv6aiZRdajYeXkp7yikMDzLTyEH2kGNW5NZdJLRMvZzIV5RZrvRV7jU2
	 9VC3W7JjSiB25HCDXGGCSNGlzkjkA5H24t+ONEel3O/3JH9xv8xTVhASk0nOAm1p7n4Ax
	 6DNpKH28ZI6Ynd9hkxX5OC4ghURVja0mqNdKTPgSNnaOH40dw3g0LSdTakiNmw0FX24AM
	 U6Qfn+TEKspf0Rw/Cewh9cFBDAMLBmL7LPpNJqB7St1JLJJreDWmg41SuvdeQnadfNek5
	 HIPq2YYzl09CgS0CDCvMQI8WqviaARZpxNIEWnY+CCZU0DSgLITMgmq0kqANcAoyIGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xM6w+59i;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85123606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 15:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85123606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xM6w+59i
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so3387096f8f.3
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 07:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646148; x=1799250948; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=imJiVQ03jwtZoV1KuWfQ0z77uw9CMa3U6XKYIqnt68U=;
        b=xM6w+59iAjNzPRVq8q+QGKR13xsSdcdk1FbEEVLi+q0YKIhn5tIypkN8seSfeUP+gz
         tXjJwe3obdm5efglLs/yzeEhNz4dimmBKXaSz5i7IWNsZaOBvObN+MUM8Whgcd6hjRkE
         UTuDWINSDEw+E5XJ+exMOvWoiquiNWKuToX1NUgMuujxiCTvCwDH4esPIgEs9v4AB9eu
         FiI+BYN3DvNEPgNJbzAE9zHVhydRZmUqkyAl2pPguyZA79OxoCNh4uEd1HFErZBGjLBl
         wLUesyPTAkc330O7c0V1ooi+GwR5N6/QfPPcFjBRocbe+glLGdljKc0n3lKeZy9ToYX1
         u9+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646148; x=1799250948;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=imJiVQ03jwtZoV1KuWfQ0z77uw9CMa3U6XKYIqnt68U=;
        b=a4fOPACx/ki37mhpR2+G81H+HO20LW9gwUobl9aLo0X5gAuS2X5TGkUjq9F8LWefYG
         nWSUot99eAeXB1wNzPYQ0eyJl2u/p+4tbr4aisuG8uXq+qOIBblej2KtE4PlVeRXHZDr
         YIRLKL+ItmE1417Wm9vcOXsyQ3hKICk8CgkL1N0wipaazafQ/44/GXCa3CFPndxvnTIe
         zDIZWXLb6O3g/S/IvxOKSZnQQmB3KJgalMSfz4ATifzqLsma5skmcchkRJ2QtWrdYire
         dUSI+zqAozCRjqddVK4p4ZPeacfnxgvDgb/Cl6kl9S/LWxK05ccRdlKLdCJC3vRw4LQF
         BQaA==
X-Forwarded-Encrypted: i=1; AL+hErHe3ZP3hN7sqRIxbO6NawrbydG+Icx8qGonOZyMf8i/QfS05wpj0j+6YeC1wL9h/TGwty1cdvu+6PcWkcw5zds=@vger.kernel.org
X-Gm-Message-State: AB4q+uGv7fW9E2a5sinpMKK8UnWBzsIb3swORXNL6iUoYksrTSVDKQLf
	VrPdfYafsdsCkejP5nIMXafbYfaWEEGa94tJmb2PgCG3ny092fN+iwCN
X-Gm-Gg: AZFdTZdUTj4r7vpZU3Ryc7+nEfEACuC+dyIIGCHmaKIpxg+AAaw8VN0i0CN+vZQDbA8
	2ZaPo64a3j0KvIg0Dg1HVgybzrf5DDP1i5RQdiSxfHrlqm9YA4BScldfrEIDgjvky0vdoHqf2Tx
	xdza9f7n35mYu5snCXeijYRi+P+saMXuX2OzMtxRGZ31x84+38oeE7SrlAYkwBKoqeTXkr8Kwe7
	28xwcgKevAWqpCknn3iVygF3Es1I+487P8cYWRYrESlmb47sEe2eiEt99l/ZI2DAssLA0gg+X32
	smqQMMLfDSyHgzhr0CqeV8jyESuVhHQG4jF7RCtdCN0vxcGw2OuOXX9zTUo1VUt2QevPmOprhd1
	bvb4kwqMytdoDv710lc8EupybgPxZZsT0vfWLSckBBDSMrCmxP70OK81NcNrl/NqS6/NfxMfG40
	QUj2tafl9Fv9tLeNZoAiR6zt3gNW2VQABrM8O7YoHeseVNWFwXfRK+N9Z/bo0MsfRgLmJQeQzaf
	gLpGof66tOV7Yhf0CcQzPkuXpopoSuzDMhyDQZjl4zCSW2S+N6plidrA17y61sh3gCGvHeeikOR
	VwYYkxUL/fwPhvUbwh4YRAxagLpVVbeCPSxeTM0UDIEj1bi2bOk22EVVjnu4
X-Received: by 2002:a05:6000:2906:b0:4f1:6f3f:33c5 with SMTP id ffacd0b85a97d-4f16f3f3ae3mr12394530f8f.1.1798646147708;
        Wed, 30 Dec 2026 07:55:47 -0800 (PST)
Received: from mail.gmail.com ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm37104744f8f.14.2026.12.30.07.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:55:47 -0800 (PST)
Date: Wed, 30 Dec 2026 16:08:00 +0000
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Swarn Priya <priya13swarn@gmail.com>
Cc: bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com,
	ast@kernel.org, daniel@iogearbox.net, martin.lau@linux.dev,
	memxor@gmail.com, song@kernel.org, yonghong.song@linux.dev,
	jolsa@kernel.org, ihor.solodrai@linux.dev, emil@etsalapatis.com,
	shuah@kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH bpf-next 1/2] libbpf: Adjust jump table entries when
 linking objects
Message-ID: <azUsYDt3urPVMGVN@mail.gmail.com>
References: <20261225194432.406225-1-priya13swarn@gmail.com>
 <20261225194432.406225-2-priya13swarn@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225194432.406225-2-priya13swarn@gmail.com>

On 26/12/25 11:44AM, Swarn Priya wrote:
> With clang 22 and later and -mcpu=v4, a large switch becomes a jump
> table in .jumptables and an indirect jump. Each entry of the table is
> the offset of a target from the start of its code section, and clang
> writes it as a plain number, without a relocation.
> 
> The static linker places the sections of the same name from all objects
> one after another. It moves the symbols of the jump tables, but not
> their entries, so in code that does not start at offset 0 of its output
> section the entries point into the code before it, and libbpf refuses
> to load the linked object:
> 
>   libbpf: map '.jumptables': invalid jump table value 0x48 at offset 128
> 
> The modern probe of falco-libs (github.com/falcosecurity/libs at
> 0815626f9fe8), 176 files linked with bpftool gen object, loads none of
> its 206 programs when built with clang 23 and -mcpu=v4. With this patch
> all 206 load.
> 
> For a relocation in a code section against a jump table, add the offset
> of the code section in its output section to each entry of the table,
> once per table. An entry with an R_BPF_64_ABS64 relocation against the
> code section already gets this offset from the existing code, so a table
> with such relocations is left as it is. Objects built with clang 22 and
> 23 have no relocations in .jumptables.
> 
> Fixes: dd3fd3c96559 ("libbpf: support llvm-generated indirect jumps")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
> ---
>  tools/lib/bpf/linker.c | 131 ++++++++++++++++++++++++++++++++++++++---
>  1 file changed, 123 insertions(+), 8 deletions(-)
> 
> diff --git a/tools/lib/bpf/linker.c b/tools/lib/bpf/linker.c
> index d537388d495..2505e11e92e 100644
> --- a/tools/lib/bpf/linker.c
> +++ b/tools/lib/bpf/linker.c
> @@ -2209,10 +2209,110 @@ add_sym:
>  	return 0;
>  }
>  
> +static bool is_jump_table_sym(struct src_obj *obj, Elf64_Sym *sym)
> +{
> +	return ELF64_ST_TYPE(sym->st_info) != STT_SECTION &&
> +	       sym->st_shndx != SHN_UNDEF && sym->st_shndx < SHN_LORESERVE &&
> +	       strcmp(obj->secs[sym->st_shndx].sec_name, JUMPTABLES_SEC) == 0;
> +}
> +
> +/*
> + * Whether some entry of the jump table has an R_BPF_64_ABS64 relocation
> + * against a code section. linker_append_elf_relos() adds the offset of
> + * that section to such an entry itself.
> + */
> +static bool jump_table_is_relocated(struct src_obj *obj, Elf64_Sym *sym)
> +{
> +	struct src_sec *symtab = &obj->secs[obj->symtab_sec_idx];
> +	int i, j, n;
> +
> +	for (i = 1; i < obj->sec_cnt; i++) {
> +		struct src_sec *sec = &obj->secs[i];
> +		Elf64_Rel *rel;
> +
> +		if (!is_relo_sec(sec) ||
> +		    strcmp(obj->secs[sec->shdr->sh_info].sec_name, JUMPTABLES_SEC) != 0)
> +			continue;
> +		rel = sec->data->d_buf;
> +		n = sec->shdr->sh_size / sec->shdr->sh_entsize;
> +		for (j = 0; j < n; j++, rel++) {
> +			Elf64_Sym *rsym = symtab->data->d_buf +
> +					  sizeof(*rsym) * ELF64_R_SYM(rel->r_info);
> +
> +			if (rel->r_offset >= sym->st_value &&
> +			    rel->r_offset - sym->st_value < sym->st_size &&
> +			    ELF64_R_TYPE(rel->r_info) == R_BPF_64_ABS64 &&
> +			    ELF64_ST_TYPE(rsym->st_info) == STT_SECTION &&
> +			    rsym->st_shndx < SHN_LORESERVE &&
> +			    (obj->secs[rsym->st_shndx].shdr->sh_flags & SHF_EXECINSTR))
> +				return true;
> +		}
> +	}
> +	return false;
> +}
> +
> +/*
> + * A jump table holds the offsets of its targets from the start of their code
> + * section. Once that section is placed after the code of other objects, add
> + * its offset in the output section to each entry. A table whose entries
> + * have R_BPF_64_ABS64 relocations against the code section gets this from
> + * them.
> + */
> +static int linker_fixup_jump_table(struct bpf_linker *linker, struct src_obj *obj,
> +				   struct src_sec *code_sec, Elf64_Sym *sym)
> +{
> +	struct src_sec *jt_sec = &obj->secs[sym->st_shndx];
> +	struct dst_sec *dst_jt_sec = &linker->secs[jt_sec->dst_id];
> +	size_t i, n = sym->st_size / sizeof(__u64);
> +	void *ent;
> +	__u64 off;
> +
> +	if (jt_sec->shdr->sh_type != SHT_PROGBITS || sym->st_size % sizeof(__u64) ||
> +	    sym->st_size > jt_sec->shdr->sh_size ||
> +	    sym->st_value > jt_sec->shdr->sh_size - sym->st_size) {
> +		pr_warn("bad jump table at offset %zu of size %zu in '%s' in %s\n",
> +			(size_t)sym->st_value, (size_t)sym->st_size, jt_sec->sec_name,
> +			obj->filename);
> +		return -EINVAL;
> +	}
> +	if (!code_sec->dst_off || jump_table_is_relocated(obj, sym))
> +		return 0;
> +
> +	ent = dst_jt_sec->raw_data + jt_sec->dst_off + sym->st_value;
> +	for (i = 0; i < n; i++, ent += sizeof(__u64)) {
> +		memcpy(&off, ent, sizeof(off));
> +		if (linker->swapped_endian)
> +			off = bswap_64(off);
> +		off += code_sec->dst_off;
> +		if (linker->swapped_endian)
> +			off = bswap_64(off);
> +		memcpy(ent, &off, sizeof(off));
> +	}
> +	return 0;
> +}
> +
> +static bool has_jump_tables(struct src_obj *obj)
> +{
> +	int i;
> +
> +	for (i = 1; i < obj->sec_cnt; i++)
> +		if (strcmp(obj->secs[i].sec_name, JUMPTABLES_SEC) == 0)
> +			return true;
> +	return false;
> +}
> +
>  static int linker_append_elf_relos(struct bpf_linker *linker, struct src_obj *obj)
>  {
>  	struct src_sec *src_symtab = &obj->secs[obj->symtab_sec_idx];
> -	int i, err;
> +	bool *jt_fixed = NULL;
> +	int i, err = 0;
> +
> +	if (has_jump_tables(obj)) {
> +		jt_fixed = calloc(src_symtab->shdr->sh_size / src_symtab->shdr->sh_entsize,
> +				  sizeof(*jt_fixed));
> +		if (!jt_fixed)
> +			return -ENOMEM;
> +	}
>  
>  	for (i = 1; i < obj->sec_cnt; i++) {
>  		struct src_sec *src_sec, *src_linked_sec;
> @@ -2232,16 +2332,19 @@ static int linker_append_elf_relos(struct bpf_linker *linker, struct src_obj *ob
>  		dst_sec = find_dst_sec_by_name(linker, src_sec->sec_name);
>  		if (!dst_sec) {
>  			dst_sec = add_dst_sec(linker, src_sec->sec_name);
> -			if (!dst_sec)
> -				return -ENOMEM;
> +			if (!dst_sec) {
> +				err = -ENOMEM;
> +				goto out;
> +			}
>  			err = init_sec(linker, dst_sec, src_sec);
>  			if (err) {
>  				pr_warn("failed to init section '%s'\n", src_sec->sec_name);
> -				return err;
> +				goto out;
>  			}
>  		} else if (!secs_match(dst_sec, src_sec)) {
>  			pr_warn("sections %s are not compatible\n", src_sec->sec_name);
> -			return -EINVAL;
> +			err = -EINVAL;
> +			goto out;
>  		}
>  
>  		/* shdr->sh_link points to SYMTAB */
> @@ -2254,7 +2357,7 @@ static int linker_append_elf_relos(struct bpf_linker *linker, struct src_obj *ob
>  		src_sec->dst_id = dst_sec->id;
>  		err = extend_sec(linker, dst_sec, src_sec);
>  		if (err)
> -			return err;
> +			goto out;
>  
>  		src_rel = src_sec->data->d_buf;
>  		dst_rel = dst_sec->raw_data + src_sec->dst_off;
> @@ -2271,6 +2374,15 @@ static int linker_append_elf_relos(struct bpf_linker *linker, struct src_obj *ob
>  			sym_type = ELF64_R_TYPE(src_rel->r_info);
>  			dst_rel->r_info = ELF64_R_INFO(dst_sym_idx, sym_type);
>  
> +			if (jt_fixed && !jt_fixed[src_sym_idx] &&
> +			    (src_linked_sec->shdr->sh_flags & SHF_EXECINSTR) &&
> +			    is_jump_table_sym(obj, src_sym)) {
> +				err = linker_fixup_jump_table(linker, obj, src_linked_sec, src_sym);
> +				if (err)
> +					goto out;
> +				jt_fixed[src_sym_idx] = true;
> +			}
> +
>  			if (ELF64_ST_TYPE(src_sym->st_info) == STT_SECTION) {
>  				struct src_sec *sec = &obj->secs[src_sym->st_shndx];
>  				struct bpf_insn *insn;
> @@ -2312,14 +2424,17 @@ static int linker_append_elf_relos(struct bpf_linker *linker, struct src_obj *ob
>  					memcpy(ptr, &off, sizeof(off));
>  				} else {
>  					pr_warn("relocation against STT_SECTION in non-exec section is not supported!\n");
> -					return -EINVAL;
> +					err = -EINVAL;
> +					goto out;
>  				}
>  			}
>  
>  		}
>  	}
>  
> -	return 0;
> +out:
> +	free(jt_fixed);
> +	return err;
>  }
>  
>  static Elf64_Sym *find_sym_by_name(struct src_obj *obj, size_t sec_idx,
> -- 
> 2.53.0
> 

Reviewed-by: Anton Protopopov <a.s.protopopov@gmail.com>
