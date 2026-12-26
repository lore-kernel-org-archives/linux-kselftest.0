Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310323;
	b=BPb51DBRLyU3fFWUdlUcPZijrpPg2FU1VfaGZLgbkZnvMzcnAVt0jr7dY9D6pasEwx/H
	 hTWRyQm853dlAvQerD7maz9kP9CyvEQqued2ITXNTcJzgasUNMotdtxpeKEePSQXgYoOf
	 atpp1yVsSyMPuiy+zne1eqqIcv2fsvTUX3gq9v+/JkWpjAlgHtcuKDy+oJ4ckok9pD5tP
	 QHRoKcDpxN6D3IflzJJ7Y180lrO+OfAWg9yWE+wsukdUKyoD+vdMV//RCMGpXjXuSGEVS
	 I3yCwuyUbdSMuUCf0jTxkxzPKOYwyKLDFzw94iET/ttvQK9bqcY14QF0yQidP/HFhtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2xFYgaB0crYWaXWBcZtcMswcd4WLM922Cmsmg1XGbLY=;
	b=4xd9cij4djsdNWA3UecMIVA1DpTo7bZO4KKxsAadGHGh2zjwx58ObD9kftgnUai+dPWF
	 wzYeaYG9ZwzpUboTJ1Jabnp54s6svmaaHmEy5Er3bp/sLhzYfvCdTknzQVsTPpSu4OWT8
	 cZ2DM6DRGGe9uqaz8W27dCodlgINSTBSN5hwJ3d+KuktvYTEVcMg4wy4rjSz3L4wfaYvF
	 cwAiYxxhw8su7vVSRp8d4XZj2C7hDven1iYbPfG1fvezOTInuNU2gHV15RisYsD6RTBPt
	 duzcdU5/R6DDOBJlf0gTfIkRxW/3ab8kChGssKddgUh4USD7xyv/0DlQ4b5BTf6RC+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ndbzru84;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D872B606A320
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 18:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D872B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ndbzru84
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a018493d57so266555e9.0
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 10:38:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798310321; cv=none;
        d=google.com; s=arc-20260327;
        b=F553gNrQFj3gxebgHBk6PEdWdDifOi5IE8kOtahZnK20/Pi9QOO29d4M4t751rCQXz
         6kKYH3WatmkFv4i8MeIA7p8iUzmelJHYeO15mIWnKFN3ww0bOJJB3DqpIV7JFdTD07Cw
         OB8g3JY22d042r0nzsrdZ3CJSyFjF1lzsX1z/c7r/EjCf2B5uZ5oAtOD1gIXC1bI8GOl
         enRr8DBd8mSbeVjMPr8SrdF+O88EQsxdx1VGCuZRRwf3S8ziaJgHr/ZobOSgIy8WST38
         8xvgbLcO0corLo+J3H51cChpkRD0+SNicZCCjzVmWaurz49RPtdQ2VMcJDheaK/9RedQ
         PetQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2xFYgaB0crYWaXWBcZtcMswcd4WLM922Cmsmg1XGbLY=;
        fh=ehSkZQg5KfSPWWpM52U8YwKl1LGSyvNQNLR9ulJhpHU=;
        b=LukKzhKMXKaOUM5lksRumJZJg5T+kyqvki4IQkYOLJBo9m+gy8UD6GLhDz7mVivHZg
         lm43ARUgd/UbHBzSyI703drmNbKY9P5OAEgAW+/9LE6XEnB5eziTT7GRt6qLRQS241Z9
         j3Fgk+i3GJqTS1OlfWO7QDiZdLXpxP9ayuC77R6Vcm+b2Nr68rkn2j8cOgt+NXrUyDWZ
         kKb8I0Fwu8/3JQHRICqqHuSP4ljepp13BoxUH3nUMCgfPWZ/9ckCEf4U3GjODV3nCl3S
         AewzoMN2cW2ZxCXlIZl9yTkzfrzqZHMs/6aGltoL7jEmSKLhKlEHgIE18SdJXTfL/ScG
         4K4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798310321; x=1798915121; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2xFYgaB0crYWaXWBcZtcMswcd4WLM922Cmsmg1XGbLY=;
        b=ndbzru84rUxa0Egf5froab8/stYbjwAnM+YWWuZ0COFSrVUZjX3aguPY0pof7yAGjN
         mEzSqfL3TjJgYRE3inp8n+RlJ8zrkB8VkUbZK86Yp9y/TuCMlC6e33uktxhq9FTFVyCX
         ucTX6Kn09ZL6E5i2wsrNylIE1/8meICE4h99n61Nz+tn6iroARLE/es+CiFMZrkRO/FQ
         jdu8kESKITaBDnN9oLu2rz+2NNvTgdTDSvT6KdEoqpC+KWV71F1Zg3Yuze9qE/+CngQ5
         x+TgnPuw3NSqKwMErmwCEk3fdZshNnwEW6rSN8zLG7qcluJQce65NZHvWHVZKFOJ4QjR
         5OHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798310321; x=1798915121;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2xFYgaB0crYWaXWBcZtcMswcd4WLM922Cmsmg1XGbLY=;
        b=SNwRuhQrcXobTyfepZeSAlF1J/4EMaO4IebqqL9tJtbpfjcPNEZ1zuQ2rqC60vw0h2
         Jo+rrKIpp0kvKhNUGkjkz9+/MDhWoOlB2TVd3a2zrtk+GR99Zios+ePAmI/CwhPvwtzT
         LerHvuX5sSAk3zaEZC7ab/kl4CfixewgwExiYJoKVzZfE5rLlHGT/Kg5kkrxGk+HpHzx
         kzQxH5Oxbx2/A/BxkOxsZFkYRUTgd+uN+RZIMQtXGFl2+6joOYwbC3iNFfMcF82srsEj
         jf6rnlpXgfqPmnJocTVjnGR9VaBbzZ65dwt2EsV2mUciGWSRgkdesX2BYJshdVTL+gu5
         Vl2w==
X-Forwarded-Encrypted: i=1; AL+hErGOkHQ4HCiE51NL6iWsyKIIFxsqinlIWL65Yr34BEy7dZLUxS9cMJzdoPnR77c2KF1DCCkEpSFoskMWejU9iP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6IAKjL1cB6DROBzuMtnaRp7pqOu/xrpRCoSETPOC5/xC3357B
	GQsomEN4DEu/++oCT9M3CpNAITpX2f0mc5Cgceu+Nwsj/Q+Aa7P7ilelIJz/I4iaLYpT17c8Tj4
	EmS0t1+GRQvqp+GyQmcfeGd1Rex66tMP2e5iWe0Rt
X-Gm-Gg: AZFdTZdB61O4NUZWiWOIzhvngnY2PcDh32/hsimPZnJZbm3sHKp0DBr2q4qsLOhmp5m
	wIKUy2tXkv6akzh2dbLqrTumieWf5EcAH8GEJJ1GfMjYc3JIfoONjWNuao3BIOVVqfMD1fN9lVC
	+QOvX3eCW2zyG4FaJNPMZTy2SCruZZ9qeFvFrCeZb+3fohkt91SXl4JzcjY83Jln5FtN0qwH3ye
	DOvRmA3H9QecHPjDgJM8qaSlsPmojrwMs8uT9Q80AlYkouMDWVLzTH3wPPhlYiWI1H7XpiIU66M
	X+uf25+dlZwMx8imImTe7Fpie8XlW2mavSQYOX1CXD7yjzyLLop5HlENuZe8cj7BjD/1hARO8SV
	Mv9MTFeLZHjFdJnkViCgrQocv+K2qNzRddTLN/+ZAxeYk1vWfiFb+lAjvk5SLIfuRYHG6cTHQrI
	jBl/6Btxxj8RPI0g==
X-Received: by 2002:a05:600c:858d:b0:4bd:c261:8b91 with SMTP id
 5b1f17b1804b1-4bdcde65b26mr1824565e9.3.1798310320790; Sat, 26 Dec 2026
 10:38:40 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226151801.371978-1-aaron.ilift@gmail.com> <20261226151801.371978-2-aaron.ilift@gmail.com>
In-Reply-To: <20261226151801.371978-2-aaron.ilift@gmail.com>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Sat, 26 Dec 2026 10:38:28 -0800
X-Gm-Features: Aa3M54pMVshiOkIMIApSffP1VbwZKAnmnTIbpB9gzy_8Es--Is2NI75G3SPjjv0
Message-ID: <CABdmKX2Phh8drSTU-NDy1CiV1yTEw8tjBU6modY-H7GPa_-s3g@mail.gmail.com>
Subject: Re: [PATCH bpf 1/2] bpf: Fix reference leak in the dmabuf iterator
To: Aaron Lloyd <aaron.ilift@gmail.com>
Cc: Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Sumit Semwal <sumits@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, 
	Qiliang Yuan <odys.yuan@gmail.com>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	Aaron Lloyd <aaron@iterationlab.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 7:18=E2=80=AFAM Aaron Lloyd <aaron.ilift@gmail.com>=
 wrote:
>
> From: Aaron Lloyd <aaron@iterationlab.io>
>
> If a dmabuf iterator program returns 1 to retry the first buffer, or its
> output for that buffer overflows the seq_file buffer, read() fails and us=
er
> space can try again. dmabuf_iter_seq_stop() has saved the buffer and its
> reference in p->dmabuf, but *pos is still 0, so dmabuf_iter_seq_start()
> ignores p->dmabuf and takes a new reference.
>
> If a later read() stops before the end, the saved reference is overwritte=
n
> and the buffer is never freed. Otherwise the read() after the end resumes
> from p->dmabuf and outputs all buffers again.
>
> Advance *pos before dma_buf_iter_begin(), as cgroup_iter_seq_start() does=
.
> If the list is empty, later reads now stay at the end too.
>
> Loading the program needs CAP_BPF and CAP_PERFMON.
>
> Fixes: 234483565dbb ("bpf: Fix truncated dmabuf iterator reads")
> Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>

Reviewed-by: T.J. Mercier <tjmercier@google.com>
