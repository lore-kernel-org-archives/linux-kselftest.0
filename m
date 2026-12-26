Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798314870;
	b=WBweFcjPox+NOYPvevt2bTl99iq5+7AuAd5jAFcdZ0qSt5IH9EEfMED1dXQi8WRSstb/
	 R1k8SBRtpFQLJNxziwuNFFN4DkI81dHbjnZ6j3L6QzxxX/VuUeXVZtJqbvYaZF6ZLMrRG
	 0mikcv6AEWd+Z+TB/hauIS94zj/iZgjbKgQ5F2/FjhhgdLnYD2xsRNX3vEi1vxM/x6/dJ
	 OIHQlypolaZOUAzxaqAMox/jhTCyhZst3+uP3ykDXlq/0EAmEBjN6j2/HjbuupyRYCxCc
	 OdCl8s1ufSIJd3+Lozqq7VXco4uKTXFCLpWIkD2FTqPNGjgZj4/0nws+VU+15Rj2mbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/ph/3rXvdajJ7L8wBaGmOq/WwtiW7tlVeNk57ia5Bd0=;
	b=GuIJ69w05xVH9+LBRbe+O72ArBdJv0NBmFwkf9VWUK8E7ESlrhNAdh5iaMOS6jwQjuj2
	 cBa725cJcbEHvlvJxDgCtGu8LgUt78nd5QzFzGhK8SW0cSiku1K5X328oDShM6C831X2d
	 QFXutwAEP3u9HzHhvijvR6O7Nv4fJ6lfPF3X1ZAdxLptLgc0bfLF8/6LRP7UVU+k35GG4
	 PWHmgFu6kG/jA9o5L2CmWkJazNUz2rXcrzZ0CvhzhE3mGsjt3kOKhs0gu7TBqR8gby49x
	 aky4lSCQfr+a6EDqgHAg7zM+5/SVsmlEW0omRQ7aYRfS0gDeeVIFC92zoqwzhb+PAnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mKFXsw3W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 979C0606A320
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 19:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 979C0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mKFXsw3W
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdbac6d6ebso272675e9.1
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 11:54:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798314868; cv=none;
        d=google.com; s=arc-20260327;
        b=LQ+TBUVzXiT+qjH8FZGGKM5kzSmEIyl1Rn3s0pjakYgLjRF+wmKCSXIFyU7N9y7U8q
         G2t0i4oj1uNKS8UfFG29kEoJvs0xMNvEo0oSDzOVwkjPZ4B5NBRQIs4FslGC2hHkcJL0
         N7S8GleS6T6eOuoFJJ9CX9i4cXXXGp6w9cSRaBo16pxPHLUY7zxEox8DAXCiurwj2Ht2
         53HNwiclf7c5xV98/Oug9cXnmi7LXKVhJXAETSSCvIk+XkRSPmTfY3yN1BSgKsatcLnZ
         baTIZk289+/2G2v3ifZYKkHI5L4QumxduJqlAB+CfXZlZWrPkaCPuk9tAXfcWRbeqdyP
         UvHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ph/3rXvdajJ7L8wBaGmOq/WwtiW7tlVeNk57ia5Bd0=;
        fh=DyK63OLNFTDT7X0ICxs4F0QL1px/X/kc5N7xRLd8CCM=;
        b=FcZ0BPpD4+TwMVL0XqdvG9rx0ZVjEKyp5uLQEixB3kcMhyzhjSnSHSh2Ipk1MYiuuP
         WOCxD0HaigLwZOCpKCQMdhgh0kTkB6/C8jT1QQ7Si9hVDg1KZENsqJXD5i+ZiXXverVc
         G2tawaQ2EwxXzsYDz54fbGsbni05dpQ6DbaOMAn1W43Wj+cmIfB5xBX5YY7BGcoAD44C
         kMfHDn38QrV6rJA1cob/Hq3lne3ObeCjHbjlt0izrgsHGlUPxdKYe8+SMgg3FQG9pYaX
         8k+GQa+E0ObW5T3j4NJIGVVzp4WTZmuiFs4s68Gvo3seagWlcOyuWsU+CdtfglCl2x3b
         z51w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798314868; x=1798919668; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ph/3rXvdajJ7L8wBaGmOq/WwtiW7tlVeNk57ia5Bd0=;
        b=mKFXsw3W+8TbySDl8krqjI3Nf+MgXxZDHyACNLYfNVJIY5S5UDN4gW+mJaJZ2F7/Pu
         vfazfRjWqCrVqdav0QO8L/Sfycqh46A6temPoqRhOqDWPAs4TEpabgwEuqVNiPq3lnqI
         iZi4t2gR01QM3OwKWmkllfdr79FHFZg13MUHU1ow6kmcd9diwTTZ3zMqxta/KKJuudQL
         U6yUCnTSqmIhnuhpu+drv1t+Bp+WGpVZfN6Sctmw8q+xVCkBSBsx5YCU9FCDAX6myrY8
         RPyIuAt3ip3MAWJ2LB83HBHjsHLS/Z7nnffv6sOF+Zd1YaA+7ZU3TRQpvGzFkXHWcR+o
         3oMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798314868; x=1798919668;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ph/3rXvdajJ7L8wBaGmOq/WwtiW7tlVeNk57ia5Bd0=;
        b=FsETyMjpRVHxHZMXPcZXM6McDBRHZxLDj440p3xU3zBgrTh9555d331sQ38CV+OS+o
         LXQNwJMyG1yCE9/Alamter04R3s+3QSrk/eNcDxIOiPFWXeAoRXmkbfPe/dBQ1rrVOKv
         TmEdD9/BqzagHCzlm3vaQ7YOErBMwy4JeSUujIn4MGWiC2cN2ttyhsOVpVgZW99JtUuT
         roO1KCBt52LMw+EExSarv1sr42FzH9g26ikKt/nn2axFLzUMYFVYiZ06RPe9fWbk/gDS
         eKmec4TU6hjmdfzF6f0o91BEHe1oNZ1IkcQWnnBW46mk+NxAmwR2DyPG7B3yzM1d69zA
         /Htw==
X-Forwarded-Encrypted: i=1; AL+hErH1SMAMDjOB4F24cyNWxMeYVmevW4kJeHKMHjUoUyzYJlq98tX2AezZaREcj3pcOnGwn8fV5J/+slHYmF7i2XU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIZs9/3rT55IywbMkPBAvE49KT2kOWXZc6ZjB4xWBWfm7txFDK
	Q6cnHSqBIYLkpEjkrHYYjmyx6MTgbA8N4xNoqHqZfBVBXIOzrU81WjR+uEWt6wpb4r8XbWG5ZBg
	W9GDRZ4H81BTvkNCXu5fXPHkJYR1iiCaHLWC7FxSh
X-Gm-Gg: AZFdTZdFsO8jpyZZJ7J2hC8C5eM0Lo3kf3jsS/jCb1dXBSNjhLKtBXKZdOK+ku6SQ0g
	8/So21uxCvPihr0hbQ2/qpFM2PriH+rq8rAudo796NzoNk/pEkUrIgWp5TmMDAt6n733MMbGzvZ
	ylHwCGuF2xDrfJkl+DvjHcf0Iqvkk2ugEpvichbz7cSY6JMP3jkrEDGdmOs6OPEYn2ZGGFHKFF6
	LXT0PhXAqT3AvnOhIzeTkQopt5DgBZQp/niM18puCgopUIEure9Tx0oColfCY2yJBnip2dum9Fn
	jqRbSUXocKT3/TihUShyEVPzr6tRIrrQQQ825Z6K9aNzQKiTwpW8fd7cszRrJYEvPQ3nG9ailIP
	Uvy7sdbpL4FaZ5MCkRY9D9Pp/jUI4PG1YaRH6WsE2Ttdww9238aLiUQzZ5e70EE92jh/V/97sgi
	VkzSQ86c3jATGEFQ==
X-Received: by 2002:a05:600c:848e:b0:4bd:cb68:e1fe with SMTP id
 5b1f17b1804b1-4bdcdf7633emr3318225e9.12.1798314867567; Sat, 26 Dec 2026
 11:54:27 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226191906.37326-1-aaron.ilift@gmail.com> <20261226191906.37326-3-aaron.ilift@gmail.com>
In-Reply-To: <20261226191906.37326-3-aaron.ilift@gmail.com>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Sat, 26 Dec 2026 11:54:14 -0800
X-Gm-Features: Aa3M54qeNjbKME7iR0XADQKf2auhfSn_bgdHTJJjiL5nBXX4q9rshjw7I7wE06s
Message-ID: <CABdmKX3jzS8Pi=WYmiJTG+jKoSzEPw9P=9qfu_DuAuGCu1Jb5w@mail.gmail.com>
Subject: Re: [PATCH bpf v2 2/2] selftests/bpf: Test a retry in the dmabuf iterator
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

On Sat, Dec 26, 2026 at 11:19=E2=80=AFAM Aaron Lloyd <aaron.ilift@gmail.com=
> wrote:
>
> From: Aaron Lloyd <aaron@iterationlab.io>
>
> Ask for one retry of the first buffer, read to the end and check that the
> program ran for all test buffers. Then check that the next read() doesn't
> run it again. Without the fix, the iterator starts over from the first
> buffer:
>
>   subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
>       runs after the end: actual 5 !=3D expected 3
>   #135/5   dmabuf_iter/retry:FAIL
>
> Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>

Reviewed-by: T.J. Mercier <tjmercier@google.com>
