Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307695;
	b=u1wvFReFj6XR5YmB6hZdAbQebu3PpTKWMJIH3VnwongggH6HnZjFEc1eg3WNMdMu3hVl
	 YFRAoJz1LuzyCfZLmMF3i5txiYM/6RKuf6q/fuCn2y6pjSQZazuCo2moccyoXxxAYxOu/
	 NJfYsWhUznDWjJm9xZGo2OW4SpQb/V6GN3QRhWTBWoPbE79hBENN2Ld5iVY2YwhmdE3z0
	 83wZ3hx/U5u5Q7L1FcJV+M9OrFIOD2Hzyxkc40w76GjZXm4WJ081Yoms4K+SF7x8Du3Xb
	 2yk3QgGRvRo+gieiDKV3b00TxasiibyWUn1S+tmZHlbBpOpES/QNavlB9bMeTPWMVDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eI8DgFk5Px6TSF/mqn0+efAcQOKEaPNjpohy/7mvHmI=;
	b=gcs79UJXYXX5neNHzRNBjIXwWKcZiiJACsQKg4nWOXS86vqNZ8TezUnxvi93MrNEtT6q
	 FhQcQm9+H06YNlnazoZg7LkiEvIw6KuSM93O2kWWmIyTTaFsG0LVKt8dOu0W8VfLOzroc
	 FKww1+dvcs6n1pnBJlUVfTENAlNCO845Vv2qZji3IAI8fHLY08TqSrO8mqhE9RX+6mOr9
	 ZKSykKO/oIIOvVzjjiooMpZtd9Z3KIn7LgnelpjVGcTj6XqqcaNB8FQ+IutQCGwkbnZn6
	 Aa306ashBmEtBc/PpHPgTrpk58iFEGzexQgGDkxqnfrbTfqszqrMQJhCm7h1WI+yyzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=je61luG3;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0CBF606A32F
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 14:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0CBF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=je61luG3
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f03335ec43so50508465ad.0
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 06:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307694; x=1796912494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eI8DgFk5Px6TSF/mqn0+efAcQOKEaPNjpohy/7mvHmI=;
        b=je61luG3QkT6TOIE5p9uTNKVfAwyPAEkhchlKZ7u2vx6aYIT48+LjFjrAmlLrQog4E
         /GmsVEcj5TKiII8kc1pwzk6fQd4RIXHYLdlWGGM17Dc3xJNFHltf3vB9kKJDW9rouJVl
         utrVz7VSPQcLt8gkzkVb9N/a4vVnCw1DMUMnPm/TagPSTciVoCFkBPwWTsNaUufCHsZy
         +30+2H9H9EpIXWvKV1VHvhDbZ6yAuqL0qHTKCBMsVmzanreFrq9ivDGQtReOKM7wwLna
         iCRbfLsJqmd51iybRtmBA96mjF1IP76GGBcy00whiXqtHfos96aiTyJtozNFfUcz8lMR
         FI/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307694; x=1796912494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eI8DgFk5Px6TSF/mqn0+efAcQOKEaPNjpohy/7mvHmI=;
        b=XF2poKpTHFalMmLnWO+xI06B0M6wJOHIuedd8v7UfgmWPckoRWN/DrYUfS0fCUQM1I
         yv1Ni988wPV9kSrjGOMRHON2vbokkRJaDT8I6MC+RfhasgH/CaTv33aX923MpdZp8+H5
         Spjkle+SSqcFT/7LuyQknZp3skQKHexNSZqK0HoX5/wv0EyrX5XDfHT8GfiSBNvNNR3t
         Yuws+LModvL58x3+fmcBM/yLExQw2ZX5kIwH3pI90D4zjQDkbO/YNIrxkFyyvzhQJNpq
         G/iLmVHsTlCui5OekEgfHROmWWc3G48cgF3i5F7CIRzfDgCXzAadhBr7gBnmlbCKr6Aq
         7Bsw==
X-Forwarded-Encrypted: i=1; AL+hErGs+x0UwoN8Bf+3pYAUPZ+9F4WAVixyrUq7U/V1wB4iKro0X5hf6Uk9oukZzEnhpbsmJxFZBkYVhioxEcxfxds=@vger.kernel.org
X-Gm-Message-State: APuU4Z+p/5p+2HR1iGp8Q4SsJ/IrkJ2/ULW9SHkJ7aXpFYgATHAb9Uku
	CIYzQ0dxy9bZ70kwTmQz10e8bX+ByagzL9U74BELe+idxSVY34MR9XE=
X-Gm-Gg: AZFdTZduhS/KR93mUg+XVFpKiHDc5gbOK7vVXaQgGV1O59vuUqIJ4fwa7PF6JKg9WnZ
	wJJw8OvyGZ5LCJ9tNAqOQdAkd1T9x9QiSE449O+aQig4NubWf1BRCrFCpm9l/psCs52Ve8mw0RN
	X+S1s/PT6+EYs0Zq4T2Hf4ia3QIdQizKvqxv13//p0InO3RJ59qcwWWlwFrHUHI/yKn1bFGomyO
	XrgbU/hNZD3nrINt+uvUOQwjGECl4qKJU0DFp39scckrva8B7Xn4Bqx3dPW6h4bemsj5/IVtpfz
	Bol+kgj8XXHPYzFqyWDRvNrkBbhs/ATamphXO1gcfpozcEZHBcN7FPQ+cGV13eQBikL86OwF3E1
	jzcjUjJ1UFgrf8JFBTSzoku99hMSOiPbwoACi0Mdd9Q337xeL4ReuGP3V0QMl1YeuB7QaDW4KA5
	VDqMWhtN3ygx7u0sh9gsztAk+ZgeMzwyJE5YMP7uv282hvtn+n3WVuj1I/k72QvHOCqE89E4PLJ
	vBoWGy8KcTUZgX/9/oXL4pSlk37s2LGzhjTqmTj9JDNNWPQ+xQ1eJGcffCcd34uBRz/fDBMlhtp
	ksRxhKtco1P6SsNjyBJR
X-Received: by 2002:a17:903:b4b:b0:2e2:d09f:d770 with SMTP id d9443c01a7336-2f03f18fcdbmr475343925ad.26.1796307694066;
        Thu, 03 Dec 2026 06:21:34 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::243:a1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0dbe86sm221141595ad.32.2026.12.03.06.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:21:33 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3] selftests: net: add tests for the QRTR socket family
Date: Thu,  3 Dec 2026 19:50:01 +0530
Message-ID: <20261203142024.15053-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179630210271.3146.11727363632224442979@kernel.org>
References: <20261202120303.257866-1-muralikrishna2444b@gmail.com> <179630210271.3146.11727363632224442979@kernel.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 12:48:22PM +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] qrtr_endpoint.c gives the fake /dev/qrtr-tun endpoint the
>   fixed node id TEST_SRC_NODE = 5.

Agreed. qrtr_node_assign() gives the tun endpoint the id even when
another node already has it, so a small fixed id can be taken for a
real remote processor on a Qualcomm board. v4 still has this; v5 will
use 0xfff0, near the top of the 16-bit v2 node field.

> - [Medium] qrtr.sh passes on only the binaries' failure status, so it
>   exits 0 (PASS) whenever nothing actually runs

Fixed in v4: if no test passes and none fails, qrtr.sh now exits
with the kselftest skip code.

> - [Medium] The commit message says the suite covers the CAP_NET_ADMIN
>   boundary, but bind_privileged_port in qrtr_sock.c does not test it

Fixed in v4: the test drops CAP_NET_ADMIN itself, so a single run as
root checks both sides: with it, binding a low port succeeds; without
it, binding the port just below the ephemeral range fails with EACCES.
v5 also checks that the first port of the range is not refused
without it, and only trusts capget() in the initial user namespace,
since capable() checks that one.

> - [Medium] The qrtr_endpoint.c header comment (lines 11-12) and the
>   commit message say each frame is malformed in exactly one way

Fixed in v4: zero_size and unaligned_length now fail only the check
they are named for, and the comments say which checks cannot be
tested on their own. In v5, size_exceeds_frame uses a frame that only
the size check rejects when size_t is 32-bit.

> - [Low] Since commit 3b536db8fb32, qrtr_create() in net/qrtr/af_qrtr.c
>   returns -EAFNOSUPPORT for any network namespace other than init_net

Right. v5 mentions init_net in the skip messages and in the comment.
qrtr.sh does not need to detect it: as root outside init_net,
qrtr_endpoint still runs the tests that need no socket, and a run
where no test passes or fails is reported as a skip.

v4: https://lore.kernel.org/r/20261203122145.144381-1-muralikrishna2444b@gmail.com

pw-bot: cr
