Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948983;
	b=JYDfx2JTN4XQzLujIIWu9C8Ja4TTlgcFpjVIvXMokXEWrrFGLklh7/xG29uAOc9pfUHY
	 0y5kuKW9JxFOK57DyKUF70xBoX0lniMmjZC7Nl6gqjYNmL4K5+Z9K/uRxyBwNACMGQrby
	 XzmltyaYHTg9cvnkykPxj4Wi/J19X7cl2TG1cs5urdW/TRQ5/gW1+HvYhEYtqp1KdNnXK
	 U8Jd9jFx9wiFUZBt7EXJf/6dTS//B0qlx5EcH1GffOEfxrLrRv3hbv5nR9rZYK3h4BB6q
	 u/HvtDrcy8gv8ram6Yt7AmhmIjSUGqeyEc7Tp84VtPsmaYs6KLL/kuAVvTk05Di1Wow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
	b=ljyYLyRLFz9xbBzEJ2wp5tf8GRJgDR/9XG2FFfJGhP40I1/4G4BXNRKjyO4YwDLQpbVF
	 m/cHaULW9fhrZD9v/8w9Nk9f+t7DwqN1mHSbU3kL3Klhl8PpaLtPcflK3v7KHlF9C7fTR
	 0K3zk4l+OoAU4OhNNk6rn6t7rVwF7niU3nJahbwWejMowzOvwzdRZ9j53kWG1UmsmI8j4
	 +1+n5hmllr4+pZOx7VeS8i+uvtMDgj+MMvoQB7pUeNGyO0Ku7VPz5ls67htvBqS//gvjj
	 H8beqtiy9zmGon02NgmM29sxUzcFSxWsYAi7k7NDaV2FystxzhHsRPbCJ/KaNhhIuIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAsYgvzk;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC72606A33D
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 14:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC72606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAsYgvzk
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1071763c88.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 06:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948982; x=1798553782; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
        b=oAsYgvzkgYTUUc0n7HPpVvAJoD/8H2SsuZpfe6nPlXp8G4MlwYuhwR9/p+NX0GdM9O
         cLlIUJqBKEcXy2w8R338ep+4rdo9ULjmVMuWemvcdPVWmPziQSuLjX7ZAiP9PDpTPnFh
         lcl8x+AV3jnN7cGi/7Unb6EvYD1fwGKQnVGH0F94avGvKDXLwJJiuswz4cQ8bHTw0YEf
         noiVklfNoQ8Ewkm+pNAkrP4ynlES+qmGHIOglVNFqaaJ69z9qVrs4VitVoQyaPdvBcOZ
         EgCu2vN44FNrJpMzlbiZOTrelTFcbu+CexLyc5NNPwVfLfDj/BR/QdJQnYCiWTFkMwR/
         e96w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948982; x=1798553782;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d2CpRitvbJ5G6isJPggLVMmdrw7KRXx2fh807Uls4WU=;
        b=nq0SWHWhIUMo6dd3edh2NLUVwEIoXEQ8fm385ywuh5vp2WbyIz41/OoLrLQe8kWmOt
         EuEoajx1Y6NMYNmoyd3V4q14KyGxsHa+npbIdOvKlHUTLmO3nRRr50WR1GyhEZXj2OZD
         JDJZiJHUJNxPlOyqde2zbJpxlDRQcrzjkwyh0xa1RuLN8+YYLPSOOzRoxNG1qS3q2KMY
         OG6kW+v3nvOahnt36fpwkP0IywJ32c1S6sRSdVCrWyCCEXQ/JrOjD800y9gYxcNlrFAX
         s1IsMWyUDr5e2wSd7CqXW7w6a28oehvm8YmMOWXEQR7/1qNw8htrsH1oZg+D0u6nvgxP
         Zr1Q==
X-Forwarded-Encrypted: i=1; AL+hErF1a0m1B8W5H9iWwlRBm9o7Oayr8hJBzrajPeGY5iXye0ORw0azikLZQQI0NQESLHwpaz7TPAVOYqSNYzMgBa4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxXn6GLuj8gTwYrYyM4N0zQHlAbFdUB6kS5I+R78rehsM1zSU3
	Exxpwgq26pMuScDGTq9xG3H0hcQUz0aXGIAKmaEUxHSd9Y8KOV8cT15y
X-Gm-Gg: AZFdTZdwBPR37HsftI8ZRGIJIYPOsWOndfZhQM80f4W/Ocol6cm9RYE7WsE6l6MyBig
	ANEJbrrvUxaFpGOO1lOiEq6sNgFRFB4ijqkqoWQAHa8Gz25Cbd4YTWRZJMVi/ZLeuT1hY7VoKHD
	b8xjA4ziXBGFafVb1o/+s06BevZ7jHkfg/0D682OV5dtTdNp6XGLY8Jtnd6txoIq1RdLGPWi5oO
	a244MOwHQnn78Evbw4EkD7DvB0Vr7PPrPnKZN8r0hLTy5LTLGgoKrt9k/ykKokB4xiy5Vz6vKm7
	4CLfE6emBP1eaMswtTw/HovfUEh1a+EbEgyaucHXyMRoR8WnNGmj8zk3qvttZcPddY/iV240KXL
	nXb+wRjl7A9x6AfZLBBtz1Ssh0d0zCxE1m4SgvZgi+kYiBqC7AhRLhhxUN9fRijazArUWtKjnxo
	/diz3ZBhrCNAftybA3I0UN+rSp0ZeNI8RU4L6c+ODbfcP58KjcnKU1W/8HmFCoewuzz+gm6oXJo
	GOwLa58DgL5DJDbJzxyutNXQhHkgwyL+IBOTVQuC5ISJzhF2D5O5Ph11bpN/F/1Eg+lVOwj2+QG
	raupD629DXPVRoL29a5wXVO+gF3ChHJ/N+qw7ugSuEEbIToK
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr2933271eec.4.1797948981693;
        Tue, 22 Dec 2026 06:16:21 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm33666206c88.7.2026.12.22.06.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:16:21 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Alex Williamson <alex@shazbot.org>, Narayana Murty N <nnmlinux@linux.ibm.com>
Cc: David Matlack <dmatlack@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Vipin Sharma <vipinsh@google.com>, Raghavendra Rao Ananta <rananta@google.com>, Alex Mastro <amastro@fb.com>, Sean Christopherson <seanjc@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, Rubin Du <rubind@nvidia.com>, Josh Hilke <jrhilke@google.com>, Shivaprasad G Bhat <sbhat@linux.ibm.com>, Harsh Prateek Bora <harshpb@linux.ibm.com>, kvm@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, llvm@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, alex@shazbot.org, Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: Re: [PATCH 00/15] vfio: selftests: Add 64-bit PowerPC and sPAPR TCE v2 IOMMU support
In-Reply-To: <20261221080635.07eba344@shazbot.org>
Date: Tue, 22 Dec 2026 19:36:03 +0530
Message-ID: <jyl1csvo.ritesh.list@gmail.com>
References: <20261221143109.90438-1-nnmlinux@linux.ibm.com> <20261221080635.07eba344@shazbot.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list

Alex Williamson <alex@shazbot.org> writes:

> we can't even
> get SPAPR support for patches proposed on list[1][2].

> [1]https://lore.kernel.org/all/20261204102826.6541bfc6@shazbot.org/
> [2]https://lore.kernel.org/all/20261204101403.6ab8973b@shazbot.org/

Hi Alex,

These must have fallen through the cracks due to work related travels
during 1st week of December and then working through several other fixes
and patches to get in shape before v7.5 merge window.

Will get to those soon! Thanks for bringing it up.

-ritesh

