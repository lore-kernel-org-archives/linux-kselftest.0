Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881438;
	b=WZ1NL2+K34Fhfd8NMDuw1a4JsHy/VFO6suH+UII4iuz79gMHRkI/pFGqknl45/YW+77F
	 62DqLaS+gLpv6JYjLkM7afX2NQooenLMDxbTbHxOyxe9vnbEvEAK1ARSgvgwVVbrSJFyo
	 dHCTNvUteVeY5DCgfs11MuaBHayg/e3kyVd5wGBpeaXev7hR16NP0+8HNmHDSuKcW2drE
	 hW9GPm+6OXxc7tU1hEJSYt+5AO+c9OFCfuhoSKsvi/tuO/2cRb5VC46wLFvwPQId1JJMr
	 DGjre94ck+NgGfazIRetTM0fAZhwqAFVXFzer6VmxiKdwiu7KJuU1yfnmFH0jJkV8Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=WTG6/lWNswbWMIS5PhYudmk/fpehlnkCkRzuOMXiLyY=;
	b=g1JevRJS65zttOEXhCBSYEJvDVsuhjaLYvfrkCg0nvpgMmHeeYeU2v0q3O8p5OhQCppK
	 /Wvp/5sF/ZnVMbCBhx0bFVm18Lfi/ncIr9ugvCnrATXTGKFnCSdZUaKx0oZBK6nHXb1xc
	 8Xsx6d42M/8rTqlvGr+6raUQHjZgfFr1sw9AnCO+OEFWiCXN/tTFLvA6MIlHleaRtzfjW
	 d+k30kyinKNJ3L6f71qTEuGLQ2aPDD8zk8d/xl2lfB2DptiBRopQ6RHCSmwMK52Cv/0KK
	 jqOi4QXkwrx8cJykfLH0O9QOEQXKjzBnrNFvHb95y1/U4QBc5fjaYC8SgAcV+VdbJxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwu7UU2R;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F33CB606A31A
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 05:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F33CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwu7UU2R
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so165704a91.3
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 21:43:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881437; x=1797486237; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WTG6/lWNswbWMIS5PhYudmk/fpehlnkCkRzuOMXiLyY=;
        b=jwu7UU2RBn47LPuU2RqQ9Do8dXHVr8mkD4PUTBZAVwQvjgGt0aVjh6iBPcQjZREjY8
         RE7Gm2c12GbxHZHXG8Twnuiiul8YSgx3Fb5Ck1UZ90fxTh13RtrZCU6saw363nGA9Chm
         Toojrys/8AWaeVAwrtohWG2GWyk8y/Io+X/i3SQYEOppw0ZKlYcp+TqYYNfH08SyBx7u
         FZvWMbVTYn8klgEpchsAoiuo2T5dVapAY2ggL40clvqr9bDWbctYx46OLWkuuBkD/Ge+
         friEDL+IN81dFj56Bw+rz0cQVtzWBTdW4c+SIik+Sevh7kgPVxpR24DO2h9FkEKPJUu1
         ddzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881437; x=1797486237;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WTG6/lWNswbWMIS5PhYudmk/fpehlnkCkRzuOMXiLyY=;
        b=uorjXPuOr4q1kKvvnpTidydpl8qIMl8LHuR1M+Yti/KKEmOelvhvN+OzRgcQIw/2wn
         k8DlPkWQkEZ/agKiWmlQwt5QhFyXuH9ZlUrsfsrXgXObl2O36JQg26r7FNHI422f1c92
         dluR0YNipKZFajvRPyQygW1q6BZrWX7uKgqOnedqPRY1wA87ulxXlUHjDhaYtoEIeGrl
         HPZP1xwgq1oeRFL/NXBkUNLyRJ0no7Jutk/TnZ3jFMjapJCLspB2cvc4oJuZHzdGz4e6
         OZQxsHioSfFxv8nJv2tB0kVpVWKESXEGpHXNMlIpw9jdnKgR+sx2sBsq3Kz1JV7Yo5bI
         zZlQ==
X-Forwarded-Encrypted: i=1; AL+hErEjnTwt9KHMFG1IZyEH+BhxkV2Qx5MxvjKms7s9HWcEeYTyOVgQE6Pwi7rrF7L8ay315PyBnCF45oRHCzm1y68=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5O2qw3HjtURdNS4wHGWMowdtkb8kK/j3mTUzQipwcoH/Pqf5+
	VqvKfNcwERFYfSmbwG6GscTBdaO+xjGgqEHH3RhicSBFKLgMMfL9C+QZ
X-Gm-Gg: AZFdTZd8MHx3fE2wiSEbTDRPhCImOuO+Ods07W6MufzWHLW4lH1vNSyEnFTfsPBmio+
	V4BpHq3t437h/NkF9dC1kbpAqXNQgXDvgyLXEuzQfH52HgYHh4cechGbDtARVcjgmIcGriYzlKG
	AuGnzXqSqhNjpuuqgnbg0Ah2IZgZs3bRBno6kwC2aLsXsnFKTbcJNSYP5X7ZGWWydlHrBafwmGv
	8zMpuXUPMF+LYwzSVvhM8AkF50ZLh+5Nr/tXgq/fz/8xX8qcdwK6qhE4oUbYK94cnPDarPdng0z
	Ws4CrLM5MiAK8GWTDPx1hiFmIXfPwwpOUS4r+VztXtj+XrOfHSbsQSxbh+rifUy1o+WP1Z6gs7S
	kxpy2ZsgS7UPHepOV81kuWjYYLLFf2BB5k6p9NN2EbvRi0ldCFnVL41Q5e9CIHPFgzke+zyvCJ+
	H4yF72xylpwjnJVw0dsEtHUoK7kNDfb5NVcbxB6zCtEUn8FXVjaAW5y9hVOFElOrS2/r1cSBj4X
	aPWfRR1rkPkISV9SdWI+nOWh/PmqaLUM6CJJft1xdls31267uAfMCu8aWrMF6xdM3TtYGY5/+xd
	Z7RaR5X/wRwqmQNudjPY+ggVHxzKTGzS6omhe/BSuz8CnczBfU1KN6Ri17pxR9m6ppvmBBsyJxl
	A7C7dKl+DgTCGt+LJcuGaW9UaDCYq+fyKdoUMThzx1XbZBSYVNsWDnSM=
X-Received: by 2002:a17:90b:4f4c:b0:3b7:e5d1:a174 with SMTP id 98e67ed59e1d1-3b86f361400mr5079060a91.22.1796881437133;
        Wed, 09 Dec 2026 21:43:57 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b826sm2181226a91.13.2026.12.09.21.43.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:43:56 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 05:43:56 +0000
Message-Id: <DNGTB41UAI8Z.2YDS0R2CQAY3J@gmail.com>
Cc: <andrii@kernel.org>, <eddyz87@gmail.com>, <ihor.solodrai@linux.dev>,
 <daniel@iogearbox.net>, <memxor@gmail.com>, <martin.lau@linux.dev>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <shuah@kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf-next 0/4] libbpf: Harden BTF parsing and btf_dump
 against invalid BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: =?utf-8?q?Mehmet_R=C4=B1fat_=C3=96zkal?= <mehmetozkal12@gmail.com>,
 <bpf@vger.kernel.org>
In-Reply-To: <20261210052021.119122-1-mehmetozkal12@gmail.com>
References: <20261210052021.119122-1-mehmetozkal12@gmail.com>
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

On Thu, Dec 10, 2026 at 08:20 AM Mehmet Rıfat Özkal <mehmetozkal12@gmail.com> wrote:
> Only crafted BTF triggers these; BTF produced by pahole or the kernel
> does not. All BTF on the test machine still loads and dumps with the
> series: the vmlinux BTF and all 97 module BTFs.

No. We don't do defensive programming in libbpf. The input is trusted.
A crash on crafted BTF is not a reason to add code.

pw-bot: cr
