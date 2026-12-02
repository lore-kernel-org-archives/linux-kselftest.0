Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187530;
	b=kcmaTmMcWKvX85Yef2kLd50cI9Ept5iy+MDqqow2EFOqP/zpf531wBMiLM9oz38RATNl
	 z044hYuxzYe383Dg/k49admyQawwjV14cASlszzyutl6YgIdqVYV8pB1uYLV2nNL1o1TU
	 fRCpyMa8Gi10x49ervL/RjvP1sC86dfRu0Dc6XkBZ3ZkPMh/JoNaCG9FCY0qtZuS3t5mX
	 6tkfecBH3kQZKBMUdbdm82hSFn05okcayezqbpiuSIvPbuJNbx4bzjRXrIHos3K1HV2kM
	 Ei9k8Dm/p0DQfutNwfUkRO7QPr/3PNnMVa/NkiFqbjWRushxTGVNAyG5Kefhs0yHr6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=mMI43E7z99DZHCr+xk7qCnvpzc5vJCRvMKocLvKJXtA=;
	b=uuMn/8enf565hertE8nVLoQrvvFjtWnia1li3sl8rqsAH664l//UV2qYFg20DTGy7s35
	 Z5U+yTvFZ8D6oTo+W28kmegZa7wkj87fzv/SjrHvVkP6keBaGLIEoeoJGLmcHFVUrZsp1
	 9AskReTXpbqPv4d8az3IxwXGWI1PBuMW1VNOdS55nrVq3FNxvia3jTh2xqqFTqTkyUtZm
	 2N6UcPjW3r/zWAes/ijE/1BK6n/kEvHKvbDVwohifZinMfWTTQfVyskNLbR9fk1g0lkwF
	 hcx2HIgO51uaj8EpRQTIEgdiV8sbWYkrnafRQqY04ziUmLuqRN7+Pw9LfeZupEelIqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpQOJqW6;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90756606A323
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 04:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90756606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpQOJqW6
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce103a1cf0eso586268a12.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 20:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796187529; x=1796792329; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mMI43E7z99DZHCr+xk7qCnvpzc5vJCRvMKocLvKJXtA=;
        b=tpQOJqW6xifnAC6Qsa0qoBTZ7BqY9X7ZhYWxWEsImlUPb0yzAicKPYhH4MYwyq4TED
         S4jrHx4Ml/NEuDZPMe3zwX0y+K//1koYAydUe0X9z8MTPcPw/T9ql2/Wo+JarKz8z5Fm
         i1+chOzV+KfY50/ZmVFeI2U4fPi0wfpsEmceQ/Bi0mMAHX9QV2EmNwMx2vMaf7oYqRbT
         4WHMp96JYjNiXQZIqczUEkBC5SGewjBy7jft7Gg4FFcEnLtmmUaWPQrVgS7ezvUnib48
         ewwNEdy0+Vz0gYo/V4UGHe776XoMxB668f7X7nMJsIs6WKhLHba+Wb2UmYg3Nsf22e67
         /g9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187529; x=1796792329;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMI43E7z99DZHCr+xk7qCnvpzc5vJCRvMKocLvKJXtA=;
        b=ieG68HuxL7QLUYFosaRSHjLB6TxvX6G8YYkZV7jzok1AsoYMMvq1LoCrnevlu3DY5U
         d0O07lTd3NR3dhmwdwp9tPDU1T3R86KpYDrSWm3EGk3AG7RK6U8+eMxL3rV+qIVV33Jr
         0HO78wq73GQhI4uyPGnS+W+ob9FMGDGnrjI8AGs1V5yexx7FJ42xcnF7y/MkZu86jHtM
         FbVbiuA9q+PwFbbmhdHqazx/5X5tWGqw5/e3r4EjnQhlkGBerSiEmbKUeGwbXIdmJysD
         Szpc/Y3EPVhiSE+Gm9+KhhmWPXYrPy7/716LAMd5PBpuWHLyWdtD1EIK0mzzIVcDIHsC
         amNg==
X-Forwarded-Encrypted: i=1; AL+hErEDI4UBCaEVmWDwh0MoAh74J0GyWzB15hPwIrcDVI3/8aAftGVoP4BR+IjxkWvZnBPHUYOtMDc0rZOEimJAwV8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9p6gklBim8dzqQULdH2GXKeiJYV25oxUWFBfOuCGAZAmmLMYED
	qRPlj4o8LcWJcd8U46kgS0zW4ocfrHUOs5RSdWet2d99mMcGMlhQDdar
X-Gm-Gg: AZFdTZcveLjedNzPbw51twbDyNmpp0ddJbZ6vO6UvWzm5OCJWPyl7CuOYXpX8k1VYN1
	9k67qfi6hxYrHNCX4XWLf4ohTjpT6771zCUk0r5mq5RgXyvIig9HXijFN0ronfbgo69jodMv6OD
	JkI6ejMzRj83huFs/aXNDMWCGurH33RTN5lojwMrBzH4bVC1p6i8AbzeA031zNPLcwOgckzNR5m
	luXxi1KKw/4c6dIGmn3uU8l9yhqqKiCdrkC+neN7h+uQQl45Fkf418m9NTwrRVIsjwxO63JcJp5
	YOrDppQpPqwoT3wL4ToTMcBzjHfLkFV2Ua23ct7lVElO4NqRzIxBeX4cTPynHAmpVoYan4EOITp
	jEDyaCTV5QqVWQs2euOPAHDcgP/ocOw0QE95rNj0hmcKY0VLzz8LWy0JqZSAaDk/A65oVEJMUiz
	u1k/fbDlhe3imjRrt8h15/6yC4hMVnH8jWBtTsJSGqXQzd3RBz1hRV91D4057UrQvjIPbT8RwIe
	tnAaaVhEIi0+URhpAqxuwigbg0KYnyyB804YplkQMTRpyqTQ/nW58W92flPDEM5wShvAyMgZB/k
	MV2KDUKS9D9RjCri27hxbPbBGurqSj/dUlFE0G+l7pQxA68+En7jrSAwqlUYQrevtWKy2QxOajG
	RbqUWX9q/bhup8B+rb30wEtFAyt8JXQLmWbSd9b8/ROyWq3hHd/ZKdZQ=
X-Received: by 2002:a17:90b:5888:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b500a34677mr25048906a91.40.1796187528502;
        Tue, 01 Dec 2026 20:58:48 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5210be133sm29086549a91.11.2026.12.01.20.58.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:58:47 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 04:58:47 +0000
Message-Id: <DN9ZC6OZHHL1.1SQ8MF28DZA6V@gmail.com>
Subject: Re: [PATCH bpf-next 1/2] libbpf: Skip reading /proc/kallsyms for
 typeless ksyms in gen_loader
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: =?utf-8?q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Shuah Khan" <shuah@kernel.org>, "Siddharth Nayyar"
 <sidnayyar@google.com>
Cc: <bpf@vger.kernel.org>, <linux-kselftest@vger.kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>
In-Reply-To: <20261202003234.2630157-2-tweek@google.com>
References: <20261202003234.2630157-1-tweek@google.com> <20261202003234.2630157-2-tweek@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 01, 2026 at 04:32 PM Thiébaud Weksteen <tweek@google.com> wrote:
> Also fix emit_relo_ksym_typeless() to only ignore -ENOENT from
> bpf_kallsyms_lookup_name() when relo->is_weak is set. Previously,
> -ENOENT was ignored unconditionally, which silently resolved missing
> strong typeless ksyms to 0 on the target kernel (previously masked on
> single-host builds by the host /proc/kallsyms check). Enforcing -ENOENT
> for non-weak symbols ensures missing strong typeless ksyms fail at load
> time on the target kernel now that host /proc/kallsyms is no longer
> consulted.

Yep. That's a real issue. Thank you for working on it.

> Fixes: c24941cd3766 ("libbpf: Add typeless ksym support to gen_loader")

The tag invites a backport. Pls drop it.

> -static int bpf_object__read_kallsyms_file(struct bpf_object *obj)
> +static int bpf_object__resolve_ksyms_kallsyms(struct bpf_object *obj)
>  {
> -	return libbpf_kallsyms_parse(kallsyms_cb, obj);
> +	struct extern_desc *ext;
> +	int i;
> +
> +	if (!obj->gen_loader)
> +		return libbpf_kallsyms_parse(kallsyms_cb, obj);
> +
> +	for (i = 0; i < obj->nr_extern; i++) {
> +		ext = &obj->externs[i];
> +		if (ext->type != EXT_KSYM || ext->ksym.type_id)
> +			continue;
> +
> +		ext->is_set = true;
> +		ext->ksym.addr = 0;
> +	}
> +	return 0;
>  }

No need for another loop and the rename.
bpf_object__resolve_externs() walks all ksyms already.
bpf_object__collect_externs() zeroes ext, so is_set is enough.
Set it once for typed and typeless ksyms.

In place of patch 1... pls double check my logic.

diff --git a/tools/lib/bpf/gen_loader.c b/tools/lib/bpf/gen_loader.c
index 749a86c..3376770 100644
--- a/tools/lib/bpf/gen_loader.c
+++ b/tools/lib/bpf/gen_loader.c
@@ -817,8 +817,10 @@ static void emit_relo_ksym_typeless(struct bpf_gen *gen,
 	/* skip typeless ksym_desc in fd closing loop in cleanup_relos */
 	kdesc->typeless = true;
 	emit_bpf_kallsyms_lookup_name(gen, relo);
-	emit(gen, BPF_JMP_IMM(BPF_JNE, BPF_REG_7, -ENOENT, 1));
-	emit(gen, BPF_MOV64_IMM(BPF_REG_7, 0));
+	if (relo->is_weak) {
+		emit(gen, BPF_JMP_IMM(BPF_JNE, BPF_REG_7, -ENOENT, 1));
+		emit(gen, BPF_MOV64_IMM(BPF_REG_7, 0));
+	}
 	emit_check_err(gen);
 	/* store lower half of addr into insn[insn_idx].imm */
 	emit(gen, BPF_STX_MEM(BPF_W, BPF_REG_8, BPF_REG_9, offsetof(struct bpf_insn, imm)));
diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index e66e848..69f11d7 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -9663,12 +9663,6 @@ static int bpf_object__resolve_ksyms_btf_id(struct bpf_object *obj)
 		if (ext->type != EXT_KSYM || !ext->ksym.type_id)
 			continue;
 
-		if (obj->gen_loader) {
-			ext->is_set = true;
-			ext->ksym.kernel_btf_obj_fd = 0;
-			ext->ksym.kernel_btf_id = 0;
-			continue;
-		}
 		t = btf__type_by_id(obj->btf, ext->btf_id);
 		if (btf_is_var(t))
 			err = bpf_object__resolve_ksym_var_btf_id(obj, ext);
@@ -9699,7 +9693,10 @@ static int bpf_object__resolve_externs(struct bpf_object *obj,
 		ext = &obj->externs[i];
 
 		if (ext->type == EXT_KSYM) {
-			if (ext->ksym.type_id)
+			if (obj->gen_loader)
+				/* the loader prog resolves it */
+				ext->is_set = true;
+			else if (ext->ksym.type_id)
 				need_vmlinux_btf = true;
 			else
 				need_kallsyms = true;

pw-bot: cr
