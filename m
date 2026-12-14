Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219614;
	b=VFkPGjuoSNiROsGFyBCN/WB6D6zyxV0gVB8oLp3OV7DChCyILNzQ+uSS3mBFAZ340G61
	 x7fWeVmVtIqtY95O3klRqEA3D7iCYLM/sQOKKWa64HlPbVY/ALodUO4PnVjjgwI2Rf1p7
	 puND4j3QNBLRz0hZpQ5WwT2VgLeZx0HkLNXR0dk9Xqqs7DjMJKWkAAlzVbVFbcibq3x+z
	 OVNIZ357iGFi9K6+/ioLzZyssECjjdAWBdo3ET3eOIvBdz3Q0IvAeOrZOxBzz9hAafsyN
	 M+WuI8yePdKFyjnmUq1rhcBbhjgosIvT1naq3R+VnDe6Ff3FwsB7wr2cJhFVv/AKEXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219614;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=W7FyywOju7rgGu07gpQJBVZ496WcnQSgC8YxbruFoEg=;
	b=UJhvfIBBP9zU+ysw3pXcn1vdUxoAoSjlO5TEd8NnIAkim4KMO+wui+ZTl9PzfMooZ5pq
	 9klNExbPGm7DlwxixvJYAn/RPsgmkH2NDl2kz2WHyGbJGDq6ZIdrtTOlmPfI0acXMlToW
	 jorKTlw3F3EFR5fSj8Otog6Ys2GtCtBHJZMWgzR/LKry3PYF9eMGsL01THiu9drQje0PY
	 TN6935lT9Z9+QL2NqH2OYHJCq7mF0vwZHnyOcsVkDzlgh9gbJpChjxsV19svmPevcK2ZZ
	 /3xSDPliSH3Zr/IvGn0YIt8Fe1KXv/6Dq8JNiCf11adTCIrFTUd8RWXfOna5vg/tM0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Intrhj5w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580CC606A31D;
	Mon, 14 Dec 2026 03:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Intrhj5w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B8641F01563;
	Mon, 14 Dec 2026 03:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797219613;
	bh=W7FyywOju7rgGu07gpQJBVZ496WcnQSgC8YxbruFoEg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Intrhj5wG8bPKudpGIEixXJcAH4SqptE3OnnMupiJiApblNWjYoGwiwzgFxKy7INX
	 EahPrzj96NWBmwgzDdnQeqFUmX/QzwsaM9c2ko4s8js62wd0DnOPf9526Bc//viekj
	 7OWLhCiDEbTp1miF2LHr8Kj1HmVwaeiwYDRPFq/Ax1azun0YGOR5usLlHQnO6vVwlJ
	 Lu1y8SA/U9+EUa/OdqACV94P00gP16MzwyNrGfshMB+o7JIK3kTIy3j2KUeTyCx7Ya
	 K9m4kERNjYqgbSlHunQ3MT1tgvtLJXK02pL+6zACjVsVWwbIjqMvBSjrZj4TUZeYnf
	 NWpDZhU0E6gwQ==
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 0/2] mm: memfd_luo: pick up seals added after
 preserve at freeze
From: Pasha Tatashin <tatashin@kernel.org>
To: Long Wei <longwei27@huawei.com>
Cc: rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
 shuah@kernel.org, akpm@linux-foundation.org, linux-mm@kvack.org, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, hewenliang4@huawei.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261130023247.2728481-1-longwei27@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
Date: Sun, 13 Dec 2026 22:40:10 -0500
Message-Id: <179721961025.2127881.7900370718141885444.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=938; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=1xi0vR8RU3s9GXKyXitZWoFKPxIfluZJzrng3YH5Mzg=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH2Ucdu5E2l9QAcloz2Lvs9DnlJrMwre0NzQKC
 jKFQNRzxCOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9lHAAKCRC7dyhM23N6
 3i18D/9luDuWfmiAGjJ53lJhBgMK3ns2Kkq6jU7MkwyzP0yrbYOYl2IIEqCcQetEGergCd78Stx
 Li1qEe4Zu9Eyt5ZJGka6vnqEIGf94mO2UJnVAWtTuOaicoJHfHVHIQ2j3b/AnfPtO0RbJai8Mlw
 8lttoirZep9UZsL+rLMMN0Yroylrz4f0cO4mTPCZc6HmQhosuDPma5OH/I6B/FBC4uChaNWLumF
 A29nYURYlU4jwIBWRdyIrBGo3y6yGf9wRVus/VH2OoGsIwIGLBmWnTtQxL9IFeT0hHTJH830Au7
 JuPuobNCD4hbTBYBn1GTu9Nzal3PE0HoX18332hwJ2dYzPRBOLyd9q4taZlRiLS/u5Pao/2ZdtR
 fR2M3u4GrGAX7/MglZBsYfLFM1cCKlAyZMT+08h+KBvRsz4S+6AB693LlXzCeRv1exLmAcG0E5i
 ltcwUj3mCVX9VAFzc4fucEZPO4qoGogfL7hsS161QlJ/dka4O7qVBfNBuH+lK0NXZLGbySo6wO9
 k4Ykr8G0+fqF+k6L8SNu9a6wlyO3Kjn6QX7MExG+19CkJQBuXp9n5eTfOOild7wlJBxrr67V0Mn
 JWIzz0Q8Alq4aqGWYAZmcBCDGbrdeyzPA7ikplk6GuuPtVG0SNN3K643ddzouR0+2jxUoQxkRYq
 zdnwoysA3C4nLug==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> A seal added to a memfd after the memfd was preserved with a liveupdate
> session is accepted without any error, but the seal is silently gone once
> the kexec handover is over: the retrieved memfd no longer has it.

Thanks for catching this!

I think the right approach is that once a memfd is preserved, we should 
not allow altering most of its properties or performing most file 
operations, such as resizing and punching holes; adding seals should be 
disallowed as well.

There are many corner cases that become much easier if we consistently 
limit what can be done while a file is preserved (from 
LIVEUPDATE_SESSION_PRESERVE_FD until FINISH after kexec or cancel on 
unpreserve).

That also means the test doesn't need a new kexec selftest binary, we 
can add a non-kexec test case in liveupdate.c verifying that F_ADD_SEALS 
returns -EPERM while preserved and succeeds again after unpreserve.

-- 
Pasha

