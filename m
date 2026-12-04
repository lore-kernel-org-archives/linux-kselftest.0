Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796424875;
	b=CVpCW1RyxNuLh8PvGsEtw7UirlXnPIhL+m3uwcIZFtMmm5lN/Zh59sFHpnajxQ7V5rMz
	 ATAwV5FCcXzeHQjTogs6cUUXHeVpWnw2YjpazoY5JtETwKU3r5ncppSHsCiotkWJ1kom0
	 NiCHlggGNpHokRr67WI27+A1BmppQgHdNTh58rsN4Gcu99WDqRKUeSRZ5fdm1Nn4an+q4
	 qTvu/in1dEPqn9visgfy0QUsgEOzrSdneYE0yZEAsiDgPD1wAKx/mycUk1iuHGGw6QerC
	 lXRowHFuDku8e/FhQCrfvbTpq7DTmXYTgu3P/sRhKDtXRFpmZ0k+XC6Ss1bKzAeehTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9hajRK8nMyJcLkvI2e4A/bQrI6/qvlb/S5qd6HhJ1VI=;
	b=tR7hwRkxwXXrMQMt0D+aUmIrxFu7hxna7ruEtt7mQeweKqbUv8WXmh86eUXpyIGjqWEt
	 V+mNbmmz9UDdoTdYiQesBYIAXHrEilPytciezV1fJ6IdcsGTncu7TrLm2GsAZabyO0TXI
	 HEa2GlLujyJR1KOC3Rf5stLQaCPmUEf6AjmD0H1jS0pwfUoOm6uyYYQorZB5/K6awhVXq
	 gyVFukofbGzhRnXBOb0aXFmaicnX07xVG/ihtFoWZNn2KC3PI3u9CU+5wr0IaWvHqknY6
	 VWsgepUngKxhDp2eKvvoNuNgpo7Bl8RieRG701XHbnju84JPNmz7sb29Y600Kob31ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iE17r6Tb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B87606A32D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 22:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B87606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iE17r6Tb
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-49d05d51553so10313855e9.2
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 14:54:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796424874; cv=none;
        d=google.com; s=arc-20260327;
        b=JRD386tzTR0653u8jT/lm3RohlHJv7OG4Cu2ReCImya779rRiejazC0Zkrmz6is+H+
         i5+zO55XCJXERCYEU1rDtucaQbpMOXO9Z1BIr+rhEKtnF7xGYkWrTgekgB9uaAQngH+t
         vdslGv3uzXq7UQmeT6bteUy5vkFS48pz1NW/e6//rCZYFQ0Dpi6W5bCFfbsg5pjwzpoN
         eUrx/VBQPlcI1yfZTlhZcS8A4Zt6JYGryDHZ4dqcKVwvYT1ifEGTF9U+bjJpd5PZO5xL
         HovMYdzb8H4bCXUIk2279g3p2SLYS2tSWXxdI/uVgb6LztBSVSJbQ7qDcLmblPK1W3uJ
         L/ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9hajRK8nMyJcLkvI2e4A/bQrI6/qvlb/S5qd6HhJ1VI=;
        fh=+aQ90YvDS5U3LhEK+qtThMLrVTqeW/SVREvjCyt01is=;
        b=Or+A1OCQx6J22BPehamxYmcR084wWVQ3sNs5DzBpWc3UyuIMqfJCNyic20bjACYW33
         kaXvGGOUCAplJIv5RP1Lqz9s7CvYo/OSUqfgnnVpS7BKzO4My6j8vBdg3BZ7PrbxQipI
         B48siSdyaaHHoIWiinoJ2kmne0w4LC408EfWNOmmKfi6PT5Vdfv3M3DnibAjlO22lh6C
         9CK3fvoGN42CVkrhXucrxHUZ+GSnnHUncaPI+4elUdP2FJ/C+wmo+c4didolUUqZIISy
         2Dg6EyEA2DsvVSpg1D/pnMcKlg3P5mbNF+FvhEf0+ljqywZ3avR2afl8bS1yh4hEBT6t
         kKqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796424874; x=1797029674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9hajRK8nMyJcLkvI2e4A/bQrI6/qvlb/S5qd6HhJ1VI=;
        b=iE17r6Tb9iyQVRfsDbR+pi1py/do3BttQ/5vJQnysRAOLo2JXGcppY7XFx7pVfXb8R
         xwgSwjtHcu5kxWqzPVinNcw0MbIro3TY6ovTO7rR4gArRBoBOHhIqF704TL2H8IDiNnO
         oDBSAecj/lLo2XYlRleFQBJxWbr/ErKMfnZywmort87nq9Un3L5HjecYKt7wyYpooMCk
         ZG8I4IBTKBjUuJuSjRp0fiAai3A9Nefa7lubAv8FJxCmPSVLSdlXqX4uZf1HJ9NU1euF
         3cIKBBONNbCRLTKbGQBKXz3KmcexmsPzFRUd269NaCtBg3Me8fUmDFehVHG0p5BwPnhS
         bthg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424874; x=1797029674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9hajRK8nMyJcLkvI2e4A/bQrI6/qvlb/S5qd6HhJ1VI=;
        b=Vc/JoHi0yw1GHvQEklAGtKa/hTVSJyv5I5aEshQZs8BYRh9Qmt5tCzye5fEvUYn7d7
         bnHwM2xqpCN1jJrdrs36p09fzqidcAm8ufuZ/RzMEMXHUb5kaGCM50TP/XjTiNly1UvK
         2pkNyCVPUMUG4NpWs3jFW70mGEADbhCqBJjDQJcNWGTUETLw/WxZtPx2VtrpPmR3z4iR
         v+T3mtrceCotBjAKYJw3JZegrKuACMtg/CZDs2caPJvAVNOXIgpuXf72vE5IoQ5kiAK7
         BCbRcQvhaYwck2b2NK5S5R0wdm/gcWYG1wacPjN9IlF/qflhb+/Jrxq08S5m7CTYNDDs
         Xi0w==
X-Forwarded-Encrypted: i=1; AL+hErHuULenkG3qdb4gj21OqPsgzTK2GcTxQjNmNAF6J1Li0vlzYS/Jw9RXMNO69MfI7dWjUH3Ev4D5MO0GRtu/vac=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CuFu4wJEELtayzuhLxjPqhtmAI0LCehCTh9oIB9t98DZZkd16
	c+CnPDnOcbLb1CuymqrwDZ0YYLkHe5pzwj012trPSOrsQzvT5MJZ0aaHko0PrWmlxFCCYq2BwPl
	W/FvlOR/goVVBjfaXkvW0NxcnpEGiSPs=
X-Gm-Gg: AZFdTZfj0CytwkOlPKjM+AWTjkOi2TcNTglzKTZx/B3VE8YCigkL/JWX3bNGM78Wbt1
	nzU8pBUD6R89z7wLfEqMod6HgA1MTPz7QmFZQJa9XcRaLxPmEp93Jk4+TUviim1kO4hy4KYt4Bu
	yz45hgXWKEUA8bhAdi1eLwMpD/lgId0U8DsoETUs6SEerC3JXX3Kk94wXftkhqsy4eK7lANdWr+
	W5Xhve2WoUG0WCff3KjZCrav6GjKzOEBMkSDgo5yeoSzR6S7tA9vDUZuzn/HUKcmtaM98OEb0VR
	pvvwsrCatDAOyvpnCIjJazuLGJzQtOkYJsCGEYTxIlr4ghgu/enx+fRxeTtNHLZGqFqJrRPONFd
	zK3A1WFBw9rQHxl0RMzjRbcVp1gPEpny/CHr4JWtEFPI4QNYlUdRFmxvvem+8brSCFAqY4P2WeY
	i5z1xp11vFU1P9ZHdYAt6EIqIaJ5q3l8+U9SwNbZIFwseaOnIPDjObrMY=
X-Received: by 2002:a05:600c:8b13:b0:4bb:68b9:f615 with SMTP id
 5b1f17b1804b1-4bbeb8c9438mr67558195e9.17.1796424873590; Fri, 04 Dec 2026
 14:54:33 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204065906.1256-1-denghaowen59@gmail.com> <20261204065906.1256-2-denghaowen59@gmail.com>
In-Reply-To: <20261204065906.1256-2-denghaowen59@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 4 Dec 2026 15:54:21 -0700
X-Gm-Features: Aa3M54oWOCGG39BsW2oHalmQtUyHMjcjIjxV6Km4ua9v5tXWi4ccIAc_43VWO0E
Message-ID: <CAEf4BzaYgGrBnLxRGnjeCK-gEUb7X1Tg8NpHpB4=9P+SrUSUrw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2 1/2] libbpf: Fix integer matching in CO-RE relocations
To: Haowen Deng <denghaowen59@gmail.com>
Cc: bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	deso@posteo.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:59=E2=80=AFPM Haowen Deng <denghaowen59@gmail.com=
> wrote:
>
> Clang and GCC can give the same integer type different BTF names. For
> example, an unsigned short parameter can appear as "short unsigned int"
> in GCC BTF and "unsigned short" in Clang BTF. Matching the names before
> checking the integer representation rejects these equivalent types.
>
> Plain char has another mismatch: the kernel builds with -funsigned-char
> while BPF programs can encode plain char as signed in their BTF. This
> prevents CO-RE from matching types that contain char members, such as
> task_struct::comm.
>
> Require equal size for integer types. Then accept matching signedness
> regardless of the integer names, or matching names regardless of
> signedness. This lets plain char match across compiler flags. It also
> lets bool match u8 and long match long long when their sizes match.
>
> Codex assisted with preparing the implementation from the review and
> running the CO-RE regression tests.
>
> Fixes: ec6209c8d42f ("bpf, libbpf: Add type match support")
> Closes: https://github.com/libbpf/libbpf/issues/995
> Closes: https://github.com/libbpf/libbpf/issues/996
> Suggested-by: Alexei Starovoitov <ast@kernel.org>
> Signed-off-by: Haowen Deng <denghaowen59@gmail.com>
> ---
>  Documentation/bpf/llvm_reloc.rst |  3 ++-
>  tools/lib/bpf/relo_core.c        | 24 ++++++++++++++++++------
>  2 files changed, 20 insertions(+), 7 deletions(-)
>
> diff --git a/Documentation/bpf/llvm_reloc.rst b/Documentation/bpf/llvm_re=
loc.rst
> index 44188e219..c420980b8 100644
> --- a/Documentation/bpf/llvm_reloc.rst
> +++ b/Documentation/bpf/llvm_reloc.rst
> @@ -323,7 +323,8 @@ Notes:
>  * The ``BPF_CORE_TYPE_MATCHES`` queries matching relation, defined as
>    follows:
>
> -  * for integers: types match if size and signedness match;
> +  * for integers: types match if size and signedness match, ``char`` mat=
ches
> +    ``char`` of any signedness;
>    * for arrays & pointers: target types are recursively matched;
>    * for structs & unions:
>
> diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
> index b54227faf..497fb28e9 100644
> --- a/tools/lib/bpf/relo_core.c
> +++ b/tools/lib/bpf/relo_core.c
> @@ -1551,6 +1551,7 @@ static int bpf_core_composites_match(const struct b=
tf *local_btf, const struct b
>   * Then, depending on type:
>   * - integers:
>   *   - match if size and signedness match
> + *   - char matches char of any signedness
>   * - arrays & pointers:
>   *   - target types are recursively matched
>   * - structs & unions:
> @@ -1585,16 +1586,21 @@ int __bpf_core_types_match(const struct btf *loca=
l_btf, __u32 local_id, const st
>         if (!local_t || !targ_t)
>                 return -EINVAL;
>
> -       /* While the name check happens after typedefs are skipped, root-=
level
> +       local_k =3D btf_kind(local_t);
> +       targ_k =3D btf_kind(targ_t);
> +
> +       /*
> +        * Integer type names can differ by compiler. Compare their size
> +        * and signedness below.
> +        *

I'd rather move entire case BTF_KIND_INT logic here instead of have
this foreshadowing comment, tbh. see below, but given how special INT
handling is going to be, I think it deserves to scream at as before
the common bpf_core_names_match()

> +        * While the name check happens after typedefs are skipped, root-=
level
>          * typedefs would still be name-matched as that's the contract wi=
th
>          * callers.
>          */
> -       if (!bpf_core_names_match(local_btf, local_t->name_off, targ_btf,=
 targ_t->name_off))
> +       if (local_k !=3D BTF_KIND_INT &&
> +           !bpf_core_names_match(local_btf, local_t->name_off, targ_btf,=
 targ_t->name_off))
>                 return 0;
>
> -       local_k =3D btf_kind(local_t);
> -       targ_k =3D btf_kind(targ_t);
> -
>         switch (local_k) {
>         case BTF_KIND_UNKN:
>                 return local_k =3D=3D targ_k;
> @@ -1653,7 +1659,13 @@ int __bpf_core_types_match(const struct btf *local=
_btf, __u32 local_id, const st
>                 local_sgn =3D btf_int_encoding(local_t) & BTF_INT_SIGNED;
>                 targ_sgn =3D btf_int_encoding(targ_t) & BTF_INT_SIGNED;
>
> -               return local_t->size =3D=3D targ_t->size && local_sgn =3D=
=3D targ_sgn;
> +               if (local_t->size !=3D targ_t->size)
> +                       return 0;
> +
> +               /* signedness of plain char depends on compiler flags */

this comments explains exactly nothing...

the idea here is to match "char" regardless of whether it is signed or
not, right? what about "unsigned char" vs "signed char" vs "char"?
we'll still not match some of them depending on compiler? should we
just special-case "char" or "* char" explicitly?

pw-bot: cr

> +               return local_sgn =3D=3D targ_sgn ||
> +                      bpf_core_names_match(local_btf, local_t->name_off,
> +                                           targ_btf, targ_t->name_off);
>         }
>         case BTF_KIND_PTR:
>                 if (local_k !=3D targ_k)
> --
> 2.43.0
>
