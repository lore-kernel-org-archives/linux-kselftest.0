Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268486;
	b=yKAQSCDe74piYOCu3aXSV8NLhWPgO9r9NVJHdUkcZ1Y9XYcHrcFvn7v7dd+PSj9ca2Zj
	 nKiio1n+tWHT9YRACWPki2HEGLPqVh79NawxQrGpdt6j0+OmqZeJ4o0JWyzA+pqILr8F6
	 jDh3Evk1BPZZrR6q683ctWu1nnMWSWkSr44LuMVkKd0SEE86k9xybWX0Q92zMIC+2xee8
	 7QfXiwKks4njc+4rr7Iu9/YuhT3qcfJFZdYEdRpS9YuexESbXqQ/muhKN5MdYKy2BKruJ
	 0kv3ozvdWFF96pizUhVnLxg0oxTMNvAf5I7mb3PEkfp8S2bqsDsHIRR0bQ+14o2Bi9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268486;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=SZZ5Kcn9UMF0azZDUqy9E7PdrJ3/i7os0AjkXWxF+1U=;
	b=Pmsxv+jZg5U4hiJnB6qhyNGf1ZXRlmpxdXbLQSJhmu38MynZ+xkmG00h3XGocKcf6oOV
	 PKLV39v/eLMX8ehFg8BL470wl7/XGK04LYl1FaqILaJBDpcy5ll/HcPVFbDcaZDxsXXN3
	 VRn8rTI5cMrZINQHfVHfarXe1stSgdBsIawpKAzK8+qtCUhXa5cY8P6aCxUO6Wa0toQPk
	 fCteRemrSAoDcuollWgHT9BcEFMzCXxWzDAIVhKSbtkElImCNPOhsGrB2kvfn84mLZN2F
	 z6B3QN7RqsjNp1577vaGFXz8+udQNJGtuPI7iD01jhMgN9QrVRiO/1Wbm8FeIR+xidw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VWAqPi/z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 353E5606A31D;
	Mon, 14 Dec 2026 17:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWAqPi/z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A1581F00936;
	Mon, 14 Dec 2026 17:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268486;
	bh=SZZ5Kcn9UMF0azZDUqy9E7PdrJ3/i7os0AjkXWxF+1U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VWAqPi/zpvKzThlepDmnqB6FHoVjyOwJZ9uOmq5vViZ0lDVU5jMhxQ6BNUuJtPBnc
	 312n9TG7LCVuxFabW4uadowb/7DmOAw5o2+nCrwpGpePYG1nlKkzcsHpNDwlQKcMY7
	 uwMmxoEbrTSMGzRMbWKH8WlMH91xdJI/fAPfP/BFFXxo37+jP61wDmcNZ8PZPRQfHy
	 Kzi6Nhv0B8qa6OUsj4m/1C13I/XifuhFTlUOMEg+6efeCOO8pzh/4efouGukPdI9a1
	 YWwu15CrroAdhzfveOepIVd6uQfMiNWDzF7sq9ESqFs+JNgcd2omdaoMZ6LDx/aL1y
	 TM/EQPQEXaA6g==
Date: Mon, 14 Dec 2026 17:14:40 +0000
From: Will Deacon <will@kernel.org>
To: =?iso-8859-1?Q?Iv=E1n?= Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Brown <broonie@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/1] selftests/arm64: GCS must survive io_uring SQPOLL
 worker exit
Message-ID: <ayAkAC_MjtjzcuBA@willie-the-truck>
References: <20261214164711.300805-1-ivanrwcm25@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214164711.300805-1-ivanrwcm25@gmail.com>

On Mon, Dec 14, 2026 at 01:47:10PM -0300, Iván Ezequiel Rodriguez wrote:
> Same test as v1. Include linux/stddef.h before io_uring.h.
> 
> arm64 kselftests compile with -I tools/include ahead of the installed
> uapi headers. io_uring.h then includes tools/include/linux/types.h,
> which does not define __DECLARE_FLEX_ARRAY. That is the build break on
> arm64/for-next/selftests. This replaces e2c22fcab26a.

Thanks, but I can't replace e2c22fcab26a as the branch is stable.

Instead, I've added a one-liner on top to add the missing include. I'll
push an updated branch this evening.

Will
