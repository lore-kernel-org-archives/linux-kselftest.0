Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796858901;
	b=bJdiyjvZzFGfGhAWlxC9cUpdFTtwEYwVWEvQMb5IbhNWb5kfiPIZa0UGyDr2zRz8Ysg1
	 QH/Y3mViwIMBOlpoXpNa3c5Z0i0pLwMlytRs1F8ayA5SjYQYQ+4J051qSP+4kbbXblHiS
	 ycW0UNSeBUWz58XhQO4osbnch/+78coZkhphhIG5s5NeKUBDpDzTWvWchMgHEevDfSVM3
	 12yOszXz43ff3jqQ0GNdkM9+AgYCZDYz+tPKROajdCfQhhwiS7n6dp/kzRNHa7uJl3qzZ
	 te2kevRtOZixIjc6mz+vtvHRZ16dgFwVuhGKCtxQvGC0Bf8gsouFO//EUoiHX568FTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I01KtACdHvW+X0O6wpC5xqGYSUK4VIfBDfeAjszX4ag=;
	b=DKL1t4zKaAK0q65PzufHp5wD6liGqieewOQCn/LAsDAfNSiewfI419fIAelTZLmeLQOS
	 E0IYC9ktgjiKyLELw67JNX0e6fpocMzsuck5jPf4cw7rDtRexPi/fDD+BhozLtQHR4Vvd
	 ddDuAGrjor7RxIZLnGamTfm9M7BXqPsvrBrAjxiN2BcHyJYzlTdh4SLSp+a9f4KCEsNHR
	 v5yDKo1GwgVUu4z3IKsPzjHLsBkpBcP957rSvS1XD1qLmItJ6q1kwkK6rndXIM/hToeML
	 vVV0Ne+s0IS5783FbTXX6ZDyCbAeKE6iYwg4VzLaSoxAv2blo9fP60dBTEcD82cSUHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0ZcI9/jq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27821606A31A
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 23:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27821606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZcI9/jq
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so20063f8f.3
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 15:28:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796858899; cv=none;
        d=google.com; s=arc-20260327;
        b=bfJVxzi5gOJGmrM7IdDxDD38EuhkeKuvtCfwSX2RrFSCM5hT4Lo4BOFC8cUsX9YPnP
         DdAT8NTsy+dXn8aq0VuvudvV/ZuEgPMlHfLjjuAWpXtJU1PXAAJl8934bmrX0uMiJIy5
         X8/wlh1c+mE5Tq7irinyGK6FRS9Wk4Kis++P+994ThfsUBPeLZ+b+9fLQq6up327ceMO
         wSmrUdMQHDwk9nFJp9P+p8j1iWR79Mugesup+j+4EcBYjwRN+A/1jexWHSkUs5rbw+v0
         N4vZiIpAmJfB56MEH6+mvK941Iq9INL5NrZAy2L+k+QPk1puW4636W5CsfzM4I24B5JY
         yfLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I01KtACdHvW+X0O6wpC5xqGYSUK4VIfBDfeAjszX4ag=;
        fh=XYDrwHtH5xaUPangBJ3C4gOZtee373OIcMF55O4rui4=;
        b=X7Yv07ZRU6V79UzsG35r13stWUjkjSxfukfHwjk8llT4OH/PDS3kF0um/AbFEgu6Mw
         9GRQEr8Z6g97xId8lCl6aCP3Vjez0jI2BenBleIZvOfAVBnz/jTRILFQDU0CjHjwuvu7
         ZPCZrmFigIVgyGIxtbImM1OTnL0olylGsrMkb+NGAETcdiOiUbrJJ1+2JT3fITjUqgEd
         FxqCR/ocBe48PLUu31ebHlXCbFVeFFJ23h0fL0/0tnodGC7smYeR96Gc0pxnPhre9TN2
         DDmKLwoup5K0/Q+qhWkjm229vv71+fp5sto3bMlf5W35T4X7wTjbIoN70wnlroAVjBbi
         m1hQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796858899; x=1797463699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I01KtACdHvW+X0O6wpC5xqGYSUK4VIfBDfeAjszX4ag=;
        b=0ZcI9/jqzz3WgPPFKqxZos3v0X7i/ZMEpp0m1DoJgeaEJMamPwPVp7Dt7RSfzG4RkV
         UYLusnsZlFSfpvQPjYWOZTfDNyg83W1VRhndisuFp2bqYhVLUH6ye0za9EmFS8djS40X
         blFqaIMOIMacKfJPh8mFnyON0R7wC2Yxo5vtDc559lci+yk9PUrySmHXUyu176tQlNWV
         9wiYMzOWjLvjdQ4iVabg9WsZChjqA34eygJ0bOnCPFVfY8s2cE8BvbmeW5rv0GEmoIEI
         zx6Xc7AjqYTX9VFOTReTq0lq/pIOrtNYTh6Tsecm9rbIygtWkhZ2XK6871huoW2wypQa
         k34g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858899; x=1797463699;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I01KtACdHvW+X0O6wpC5xqGYSUK4VIfBDfeAjszX4ag=;
        b=AsCuhZlwZ8afowvqGYK20YBhxvbCrG236ksYq/9ZBQUxC0kwi3hjhuFmKMDowaETx8
         DadD4rzamyB4nvA7BmlSnTrLsQxHfyjvRAXHL/y+ZWWC9/ALCERc5lu+RzesVCfMcQl+
         /qRb3UkYs+s/mxNAx5WTgdN1QsCO4CI/RTTPz7Vd2Sc6kTp40detL09pvHfdJEHLqHNM
         TFmmLB39n5Rfp0nnxTd5yO4LBwtOrHSrWJ7k9o7ds1trMmB6qpS9amdFeMhJ1a+HbC4+
         XwzaIBTMiWeAHPkC9MoZM+DOgvlGmZN6CkmFdwf+6+SFztnPU0PPbhnwN+0NhKV+1qD9
         RG6A==
X-Forwarded-Encrypted: i=1; AL+hErH4EYBMd7HkuZU5T3Nfp303LVsYVd0vB1A3r9G+FaQrOcG1d9DgrpV1S0xL7AABEYUuN0ren/jPx5aQrFRWyig=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KYoA1fjclPF17J53JPRkjFHkIbbTDFAfuwZu2kGkWwVf/edNp
	TfRrcnhuTORTQ6XxfsunjuAZ1Mq/P7r3L12ILDGzsR/BFPX9p91N8Kwfizk42Dd+z/8SAawF+Ul
	Bpikzstk3msYqV13eT9cEKZxV9635RF8=
X-Gm-Gg: AZFdTZdUU3RfhXdkWRFgHAeQu5NlCWNysZjOeuDGo6ZFlqVFRJkikazmhBb8js568Nz
	qQm6XVJQp1ZaB6GJhfH29XoZ+DedZ/5rYj9BpubhKHIzkQhlx0OiualOoDta00GpYCylD04R5DJ
	DdHmYXWUzJunii5e/QFjJ2v2ugydSfsJhzeqrQ02B+/1FV8TDESVUldi0Lb1JJvUXDbG5rZBRB4
	aKRptYxbXdZirOZEZjTngkCe87PLLlBbDVBxsuH3yjE2nRaNW1wXJ253liEZ9SyMtwVV00PLLdv
	23t9Hk/iFG9+25gqPYqKuVUrmbau+SN9UnLr4bY8J4Ao3Ip+hs/vkuP9GwDbbGmk04D4ToJx7jX
	1sJYoczLIu18aFQZIlMtYhNCshbegmpXRzuMmTbRpFGuf0jj48HaiwovV/5TLpdAIMCbuVc1Pud
	f2KeTV5x3D8cVo5Iib5g==
X-Received: by 2002:a05:600c:46c8:b0:4bc:1d21:f1ce with SMTP id
 5b1f17b1804b1-4bc1d21f302mr310915e9.10.1796858899570; Wed, 09 Dec 2026
 15:28:19 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205211943.859833-1-mehmetozkal12@gmail.com> <20261205211943.859833-2-mehmetozkal12@gmail.com>
In-Reply-To: <20261205211943.859833-2-mehmetozkal12@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 15:28:08 -0800
X-Gm-Features: Aa3M54rwD7s-rwvCsucniEtt56Yxv3oOm3m4BY1rDNowcCG_hJ-iVIFfYKpOi-8
Message-ID: <CAEf4Bza6voiziD9syeyKKxGztXtZ3bk263ROVP1WuxjFj4fAxw@mail.gmail.com>
Subject: Re: [PATCH bpf 1/2] libbpf: Fix elf_resolve_syms_offsets() for
 binaries without .symtab
To: =?UTF-8?B?TWVobWV0IFLEsWZhdCDDlnprYWw=?= <mehmetozkal12@gmail.com>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, 
	emil@etsalapatis.com, ihor.solodrai@linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 1:19=E2=80=AFPM Mehmet R=C4=B1fat =C3=96zkal
<mehmetozkal12@gmail.com> wrote:
>
> elf_resolve_syms_offsets() looks up the symbols in .dynsym and then in
> .symtab, and skips a table the binary does not have. When .symtab is
> missing, as in stripped binaries and in the shared libraries most
> distributions ship, the -ENOENT that elf_sym_iter_new() returns for it is
> left in err. If every symbol was already found in .dynsym, the function
> then frees the offsets and returns -ENOENT anyway.
>
> As a result, bpf_program__attach_uprobe_multi() with opts->syms fails on
> such binaries, while attaching the same functions one at a time with
> bpf_program__attach_uprobe_opts() works. For example, attaching to
> getppid() in Ubuntu 24.04's libc.so.6, which has no .symtab, fails with
> -ENOENT.
>
> Clear err when a table is missing; the cnt_done check after the loop
> already reports symbols that were not found.
>
> The fix was written with the help of Claude Code, an AI coding
> assistant, and reviewed and tested by the author: attaching a
> uprobe_multi to getppid() in libc.so.6 by symbol fails with -ENOENT
> before this patch and works after it, and the selftest in the next
> patch fails before it and passes after it.
>
> Fixes: 7ace84c68929 ("libbpf: Add elf_resolve_syms_offsets function")
> Closes: https://github.com/libbpf/libbpf/issues/953
> Signed-off-by: Mehmet R=C4=B1fat =C3=96zkal <mehmetozkal12@gmail.com>
> ---
>  tools/lib/bpf/elf.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/tools/lib/bpf/elf.c b/tools/lib/bpf/elf.c
> index 700c3911a..a1fb64e7c 100644
> --- a/tools/lib/bpf/elf.c
> +++ b/tools/lib/bpf/elf.c
> @@ -438,8 +438,11 @@ int elf_resolve_syms_offsets(const char *binary_path=
, int cnt,
>                 struct elf_sym *sym;
>
>                 err =3D elf_sym_iter_new(&iter, elf_fd.elf, binary_path, =
sh_types[i], st_type);
> -               if (err =3D=3D -ENOENT)
> +               if (err =3D=3D -ENOENT) {
> +                       /* a missing table is fine, cnt_done decides belo=
w */
> +                       err =3D 0;


applied just this patch to bpf-next (not bpf), dropped selftests,
thanks for the fix!

>                         continue;
> +               }
>                 if (err)
>                         goto out;
>
> --
> 2.43.0
>
