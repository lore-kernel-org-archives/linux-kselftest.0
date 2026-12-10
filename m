Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796867808;
	b=aQY+hfg8ISzokpCap0Skg7BenKqfIgP+cTiy9k2oM40AP+ncDjjEgWKqGmykaV5ZRudC
	 cAJ0K+SaxhLDm68yX4H9EqFc2JWWiIYbJqc04ur3WTNE7RY2obqFkd4cDKC/8Iq/SMukm
	 eSAfBlHVVtVLlGl983CAAoa9uIsuE9Rn9Cn9zNXrmq2wldQbIbsGzuB43+7ohi7ywbURV
	 zfjRXnkC+0a7QaHQ6ctEY351OxPzO0lxulTKWFN+O6jKFtHlSiPM0151iuKvBYgCJIjum
	 Rrr5gHspolYK6t6cSYQoqZQcUyF3n0DP6bKjD/RHbyCwxb/JDPspRzJ2adnfXoeAmtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
	b=VvwDDgIZc1yuRsU3zORf2Od0uyERxLFz6tSoJA8FB/1hx4i9lVPMNjM9WWK/6DT1ig1p
	 ZvzRZpuUhKoiMWPxSFguW26eT9T6Fz9pXydUB1DDrAa8i7F/lKteS/nVgLW69asDhD7+o
	 4COvpyIHITyYkeIQivT3H9Xh0HuLnQHbBU7oy+qHuVyEmVNg8pWSWAInE4ZkhLVSTYtQr
	 UhLLYenUryVePQSS8r3UwL1XHNVXJ6ewl5ynWwGGxxKsKK6eQKFVHyr5fUu8u0QfifOlY
	 tbtM02yLrw/CeencimJL2SJLbr3PwB4CrCVb9YLa2K98IvQ4qIm2wwZAQqctZGsITng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hfxHeNWE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E30C606A32D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 01:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E30C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hfxHeNWE
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c521de65d01so245662366b.1
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 17:56:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796867807; cv=none;
        d=google.com; s=arc-20260327;
        b=UBhdkYQnWPv7FC8dIrrzlfU6wPwQRuYxtch98wFOCO/vki7WrFvoG5bEkQv5y2JOEY
         kX0YxCAhJlQ2fQpi6yqVle0O42hd6CJyQz9Hlmmc9lURLE8JB1EENqgH+9b5PYPCZjPT
         0LVX4qR3b3xcJt6vdx8hDFS7vSYGZQGc6OYagYyKnHyj12J0zHHy4IscncA8E0VUuC0Y
         B1aSXRQO49uSbgRdo0nTTlJq7QcMrotsewLJsMD45MhJxv7yA7Qfku1SI8/fAVAv4sin
         d51BHMbI5+9wGQGyVUcpjxqzGqW5B2SzFGOXUqWLTqa3Y8dF5tQecUGxtZEkSfQBkxNE
         +oow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        fh=8CkZxWxz6ygNZzlluOxjcDcuyoV2k1hOcDFQxY/bwA4=;
        b=LD7gu49oK3YQkz88QRcLrsv3y4N5PzfFlYRwad4RvkWQ30zCYCyzrSHydmXlgFGd82
         51cdvhcTiQOKaCBXtn+qWXNduzswcTwdwf4t4Ehlolmv6w6hUT/Hq2TjVTI9ikEeyipA
         lEQEVIMk4/jwH966OpNEGIqJWtTsuol/8JLUyTFho11QjWrqE5/CJCeoifXbKY6GnRnU
         OWQMtKApKEs/m0ItJtSJ9fELGaEXt4QLmSEQVStW22d9gQnwLG6jA+axS4RKobbC3Rua
         h3kgCqJGSkDhcnaK354zAvq455pVlmKxaKbwcqUBcXMwvA3hc/3ppwpS8j0KXo3EyRDu
         czlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796867807; x=1797472607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        b=hfxHeNWExUs4PCfCEU2TuCarmRZ3R6efmFd1kvI5Szh4Y+xmd/IGwEgDF9/nJTYivN
         D6QDsQjqk0Q21dzdj/XHDPQysBRbouvgtt2mqm2fGaQ8aZCVRRYFcf9VMlKRwiChriQI
         sFrMYUmH/d5frPlM0huBSztkXdzY/RdbvYwgntKDb2stcCi/LuXYt6+pFdzerWWGKbyR
         p87zBk6x+UcGWCeUaE8QpR7vIv2XHzbe1A1Ecea5b0fTZ0OpVZWCq4c/5bIQGY0K/V1J
         TmswIp/e0PmWMbzuQaeHxJX2VLNyResO1Z0We5dCQtAbW3tYEugyedytk56EQC0Phrvx
         aHnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867807; x=1797472607;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LG/MvBLZx2NrgD7vGTYbR3g33dY6A9+p7A5FkO8hTZ0=;
        b=qX2lE3TNHjoIgcG3WdT3XHmNS3+lzyg8XktumT0DYZf0oC70LSw4kKGk78xjK6lDSS
         waALKeJJKCSs0czLt8lICJz5AN/EiWA3BRYu4+fhaJEPENXTeqIFtt1RiiPZifibuzhz
         apTmY7Ns30GDrEkbdkAy7CNctth/GDj8GNL0FtHZBG77oV3RBLccTIHSqyPfK2nByDZm
         UuLr4ZrXPRwI/nyexcLOgdZki51WQWqk1K3MwCYpbSVJmXHix41MBQTYGMT95qRwO8Bq
         8Zu/2XnYrUEBpDSv0suZMJv5FsjgQnFA5eJGBAwvxDDKZ+buBf5Bbp9y5Du4gafOHYlU
         zXKw==
X-Forwarded-Encrypted: i=1; AL+hErF813uqb1XEj5kKoebduxNNCz/QqKpE8uwRGq2/QD+qObR3Er0dFpyKX/VttR7WI9SIzNLe22U+Y26XzhMLT4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjV8hpebMiNKb/yUoS08jymqIAiYAsUd5jHskK/3VEbZBYBBkU
	yZAzef9JF1MJA/OccCbhC21yXRbFHbx3Kpk4PHVcJEcX9Jg6adqitHhLbw1UCmdKSZkTguWZ/6r
	6N/at31De2ajnqT9OpDhNzoYOST5xZtJmHMNIueEB
X-Gm-Gg: AZFdTZdOvrKTP8bw31LC4zDJOU1WSgwW066VPiHhuwdsrJGXrGGrH8VCOFpkl4YM9rf
	XjqdIgo4JmUTqsEXIBX61LzFlVp+FM+rW/O6rIRrqiEI/9cYlP/3Vff4Rsl+R7hWSLFyc5zmdsf
	UBS91Fp2+9jrKp2UbUpbQSX7RltwXsQCWFmvB/34y4ycEHB1CIisr89Q+dE1SYLKNxRIICsv8Ng
	Dafqi0mpw5azFeyhUSQ29Qn5EJofYz0+/q1Ss80T8io3kz1MZry2c61iddy7UCbKqUK9zTopFUw
	ILv4zz48uRmvoS1T8CKCoU6kklHiScL1A9F+y4fLfZi5/lXrS9wTq8pNGuL5fKwNNTifrR+XEgL
	oNqugoCTbcka3AhecOpYxtI3THbyF8C+Levb7XvFisUWJv/IYOcXob7uR+uEgSG7dhw5TVQEIwz
	KMKQaKogwS0MVbl3Fz
X-Received: by 2002:a17:907:7f88:b0:c55:8f9e:ad15 with SMTP id
 a640c23a62f3a-c5596609b62mr337813266b.43.1796867806625; Wed, 09 Dec 2026
 17:56:46 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com> <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
In-Reply-To: <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Wed, 9 Dec 2026 17:56:35 -0800
X-Gm-Features: Aa3M54o03mR4tWuSfpG35gf3DM_U-cTnHbvEXzLuVekVhkqQiK8C0sYTxmyKBnI
Message-ID: <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:59=E2=80=AFPM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Tue, Dec 1, 2026 at 4:15=E2=80=AFPM Samuel Wu <wusamuel@google.com> wr=
ote:
> > 1. libbpf typeless ksym (8CPU Cuttlefish VM, BPF):
> >    Metric                      Text parse  KALLSYMS_QUERY   Change
> >    --------------------------  ----------  ---------------  -----------=
-
> >    Resolve 11 typeless ksyms   152.6 ms    4.41 ms          ~35x
> >
> > 2. Perfetto symbolization (8CPU x86-64 VM, 175k-line):
> >    Metric                      Text parse  KALLSYMS_QUERY   Change
> >    --------------------------  ----------  ---------------  -------
> >    Init                        131.0 ms    0.04 ms          ~3000x
> >    50k symbolizations          28.6 ms     3.5 ms           ~8x
> >    traced_probes VmRSS         15.0 MB     4.5 MB           -70%
> >    traced_probes VmHWM         23.7 MB     4.5 MB           -81%
> >
>
> The series looks good to me and numbers are pretty great, looking
> forward to be able to use this everywhere.
>
> Not sure which tree this ought to go through, though?
>
> Either way, for the series:
>
> Acked-by: Andrii Nakryiko <andrii@kernel.org>

Thanks Andrii!

Since patches 3, 7, 9, and 10 touch bpf, routing them through bpf-next
seems natural.

Christian, Andrew: with Reviewed-by from Randy on patch 1 and Petr on
patch 2, would you be okay with the remaining non-bpf patches (patches
4-6, 8; fs.h, kallsyms.c, selftests/proc) going through bpf-next with
your ack?

--Sam
