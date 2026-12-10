Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928208;
	b=fy88FA6iPZnEnUsRgOOe5wtjXIlhpESRhrWYcmBUqjNYABZg2BZmMVvo3A0Qq49QheGY
	 8xSpGfWyaTyd7nFQS+RuRxc3UBTiLWYJC2OrLPQ2AR/k2f87sYhaeVlUihCmqT3KJmHVB
	 g8qQMQ1GiIQCHmxkHHmwQzaokaN3/F0FqoQ64tJBpKm6fD9spxrlgX1eNooCNurc5J0ri
	 BuWP2dI5TDv3h5wob5bsOFi3A6Lj+7zJrHEAC4Hj3jCGkeo46mopP4JRSu/Ph58owP+l4
	 EkNhsYNd5cZ3HL2/6WXtUtGMU3VBMElIGkEczFh2fPG1Zsj3s+vgyXrthq2zSvkwE+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=1DrmUXEmZUVPmaQ+GrVKTLAMyCeiHlaCY+YozOssupU=;
	b=sAlSvy8R+xv54pS7nKm04hV1AmpzGs/ggnySCOdg5RWL5EqvGV4rrTLboN2aeeQMFCFL
	 gNUg3zXG3INS2RX9rvhnZxo6e4v2ob7sAfwGjwC99Yw9QUegUULy9IHkBmykAREp7mz4u
	 zG5Z8bGj3Y82+SepCGF21IFAnFpY8nIlvepu2Jc3X4QvCazIgmKMJtqd8GnUMVF5rwGEI
	 iL/3DhyST4xpiAkzMh8dEhYhMSlOOT9R1CgAwEbSxzxU+tDl0tYrdjsuGhrsHNoYQtyjb
	 2rzzXPSVOWfCX+KIaTD/e2kUv4fo7JBN55bfu6lGDFVJ5hnZlNFnTQ5TnkxbEynfGbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=RnX6EFjF;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D10606A31D
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 18:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D10606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=RnX6EFjF
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso39148a12.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 10:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796928206; x=1797533006; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1DrmUXEmZUVPmaQ+GrVKTLAMyCeiHlaCY+YozOssupU=;
        b=RnX6EFjF8Pux6d3RJ9GnnfcQ6DfT0Fqk3sTKONVGxeuMfH9sSofs/fAHEGMEuJ0fPV
         WB09Ub2Pky6PB+Im8I9fZlAqEWfSQQHBnZJBljP64cYuah2Ia4XkL1mPLWk9EwcLfJy7
         oHeNT8M713GSfdAAtiClSbfrRLtew+9H0DHAJvpya0vH6/3RdoYHiEGo/Di4Ot0JMHBV
         mhkEv9ki/VLjjbyxLZoad8bUA/QgiKFjoqMNjkYI0o1PiU8TMJYSCOF2Br58g5Xba5W+
         38Xk7QLtMlm8cKeFRhvBffCorfol3o/IJPFPt1mbSfJm2/2zDkKTGzQjPalyWn/6Ymi0
         Nixw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928206; x=1797533006;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1DrmUXEmZUVPmaQ+GrVKTLAMyCeiHlaCY+YozOssupU=;
        b=GEEgWY0+kBVM16UaotpqicJN1FkWV+YaOv0SdoL8sd99jyRcTdAPapNvZl3YJTRNmU
         Q3XYQR3pZEqBnOUMVxZAs3pAx8wOHsOVUBQPY/Cr0NTXw2pRICYXWNW2S7i3L1sbVqU1
         E7FqgBbFz9JyHrhrdluGd275MDySATX4ZOzY2E6CTAXThQt31YHIM9QLzsYKJ3z//zsB
         F8NuM54gWQp+sAWSwMp0fX7habfut25/feVeh8DyBzOckQGVbacfF2nk7IFKw5zPiqeK
         NibcTUgAtXdC1uudfQdhl83TlE0SdN2xymzvY2VNzu4En+ClzyUUZHCfOY5mHmMkV7on
         m5rA==
X-Forwarded-Encrypted: i=1; AL+hErFyPhoLdKMxW5uslFRYZyuoya8mZ1xvbDVd6DuLuP8Xz0FG8Q65kIfoj91wNcjGOuph5Wi9yKGnFbrovo/oBvc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmWBqiiTf15LY6qBU9XuhgQOQkW6GTYTwCHR9+isH52bn1KAds
	0yDAjStLjKsUXKxER0E+B6X22izqcKTzPXCwiKC+l+oNEb03RXR2ZNpx+DH+0H4If4Q=
X-Gm-Gg: AZFdTZdPRHGhYJKdYGcuzZDKyG+1jdtEBYvm/UnIQYoD1z9a3L6ZlfZ0r5OvzBhNbyT
	dI9mpqMUAWb+vtQoN6+4x5DMsvcz2PYWHq1Eds7NppShnRlvBR04luGuZlrjJbMwj5ZopDot85b
	wpgHnLy6rMpXWSK14PJhWr/ba0xxicUoeIxbs4fEYW1G6LwqEFdQ4iMra9hQ82tSL4DvJgvKX9F
	AQIE5GIJKUhR5ocn2j7sm7Y6s6E2DqIQuTG/UgnJ0fRrHe1ccgAM9acK7L8MY7usuJggqr+VEa/
	J6gemjk/L+7PioUcbR2PklMPS8RDirQUyOgNoQPjdaZyi3JhIKJWDtG+TMyt2IZz0hXkXLsgQB8
	pv1iG1ZFD100cc9doeZqqreCljASP1OVfbcscxW1XzM+758TSFX/kNLLZEuFk2x1hk9quYyVv2k
	dEKuNmlzskIoYReeLzaKO2cN+K0+CauCq0Ir3tBnrK+hZAONEha0WR+M0G529oYD9dzSjXpYbZ/
	2BAC+3F4pHshSh5lNe3UadH/vNgCYuibq4Yc2a/awjyn2rs6uy7yb8LgoxYMAQHyovQY1oVmkV4
	+s0DzIi/qRdj/RNYh26Y
X-Received: by 2002:aa7:d14a:0:b0:6bd:69a:6290 with SMTP id 4fb4d7f45d1cf-6c16c7bcc20mr142048a12.33.1796928206446;
        Thu, 10 Dec 2026 10:43:26 -0800 (PST)
Received: from cloudflare.com ([2a09:bac6:506a:2432::39b:cd])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046ae47sm89607a12.16.2026.12.10.10.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:43:26 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: bpf@vger.kernel.org,  "David S. Miller" <davem@davemloft.net>,  Eric
 Dumazet <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>,  Paolo
 Abeni <pabeni@redhat.com>,  Willem de Bruijn <willemb@google.com>,  Simon
 Horman <horms@kernel.org>,  Alexei Starovoitov <ast@kernel.org>,  Daniel
 Borkmann <daniel@iogearbox.net>,  Andrii Nakryiko <andrii@kernel.org>,
  Eduard Zingerman <eddyz87@gmail.com>,  Kumar Kartikeya Dwivedi
 <memxor@gmail.com>,  Martin KaFai Lau <martin.lau@linux.dev>,  Song Liu
 <song@kernel.org>,  Yonghong Song <yonghong.song@linux.dev>,  Jiri Olsa
 <jolsa@kernel.org>,  Emil Tsalapatis <emil@etsalapatis.com>,  Ihor
 Solodrai <ihor.solodrai@linux.dev>,  Shuah Khan <shuah@kernel.org>,
  Sechang Lim <rhkrqnwk98@gmail.com>,  Michal Luczaj <mhal@rbox.co>,
  Mattia Meleleo <mattia.meleleo@coralogix.com>,  Kuniyuki Iwashima
 <kuniyu@google.com>,  linux-kernel@vger.kernel.org,
  netdev@vger.kernel.org,  linux-kselftest@vger.kernel.org
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
In-Reply-To: <20261209094532.72177-1-jiayuan.chen@linux.dev> (Jiayuan Chen's
	message of "Wed, 9 Dec 2026 17:44:59 +0800")
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
User-Agent: mu4e 1.14.1; emacs 30.2
Date: Thu, 10 Dec 2026 19:43:24 +0100
Message-ID: <87ld5xugc3.fsf@cloudflare.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, Dec 09, 2026 at 05:44 PM +08, Jiayuan Chen wrote:
> The stream parser of sockmap keeps producing bugs, and the fixes for
> them keep uncovering new ones [1]. A verdict prog works without a parser.
>
> Mark BPF_STREAM_PARSER as BROKEN, so it can't be enabled anymore.
> Attaching a BPF_SK_SKB_STREAM_PARSER prog then fails with -EOPNOTSUPP,
> as it does today on a kernel built without the option. The rest of
> sockmap is not affected.
>
> The code is left in place and will be removed in bpf-next.
>
> There is no Fixes tag on purpose. This does not need to be backported,
> older kernels can keep the parser as it is.
>
> In selftests, remove sockmap_strp, which only tests the parser, and the
> parser cases of sockmap_basic, sockmap_listen and test_sockmap. The
> redirect tests of sockmap_listen and test_maps keep running with the
> verdict prog only.
>
> [1] https://lore.kernel.org/bpf/DNATQZRSALHZ.3VEYGIOVIMDFN@gmail.com/
>
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
> v1 -> v2: Fix CI failure.
> ---

That's definitely fine by me.

Acked-by: Jakub Sitnicki <jakub@cloudflare.com>
