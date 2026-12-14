Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267776;
	b=RRuRTTJlrRHaoiRDlgr0lIhGbOGLuXHNYztcWkQKomHXwh9nyqvDV56T5wU6xshIiG4f
	 q7IqiWMqWl83IlrPUAZhcuyyCfI/T+RHyarF0Ac31fxneBCe8/sqZ+u7jBT4bCgPOUiuI
	 Sq/Gyj+ZSG0lsV0ACzD2rPZKn7h0HW3sJUVy53W8xLHnenCw37OwG8/7FxB8HGR/VGbf8
	 6yjA+3zUa2xr7PzQbKeFgTQCzjwn4VlCru9TQrrg8D57iTe0/8y5MWCYiipyiScwLGCpp
	 ZyM2H6kFDfPPx4ttBSdMyAzQj04dPQ8twaRhUxtoAS2aFQKhT9k1SnYTlK1/DXHkn0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a29JgVlcn+7bGVOvK9cXgqxamfISLYMg8nCo6dWhotQ=;
	b=sSifyysk3nWUYPxDWTpchgcczMTCQ2m/xWn1HPXEisLzG3Xu7rtdaNGqYCIsZCJZ8FKy
	 7mIjhvuK8gXOu/g2T0Uw605V6zxDneWxrveDy8kqYNLVExo7FthRSM25hrmv/6WX0tw+n
	 saHfCl46POjcFw5vQKL5fVEA+ehxkvwM/M8FIGlhvT/8KYyeMKDwssgAZRSTFqNCx3/f3
	 h+fQ+crDIrs2Nh9Qw/4zLV51xLtsuXOYoekznmfKVQSYyt5JNmE4HH+nCguD4GMdDFcIp
	 C0ZqdGr9Z5uu9vrkCEvzX/dCcW3Lx4oHwqrjiR8YJb2oJYJGBBQYvBWWpwixaEDn5iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRh3ojFF;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA29606A329
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 17:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AA29606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRh3ojFF
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2dca7d39so939746eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 09:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267776; x=1797872576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a29JgVlcn+7bGVOvK9cXgqxamfISLYMg8nCo6dWhotQ=;
        b=MRh3ojFFNElpntZVMRl5DqI7Cdy3WCU1T7g1RJFkQvS0EjbsKJNG1F6/2kef60NdM3
         urv8p0a6Xh3TAhhtU4O0cAh7/px/G514gL/RSnyxypTk3b1XoQs7RMRFlJ4U8Ap5L6BW
         s8QR8iLXd3bODPxXUo2CuE6c9rHO4d7HCnnMJwuJYzlrVDvKg8/yooj0mBgU7HX5GM38
         ClEkAHzOBEmB+0Flc98czWinvzpXn129BOIPHaWR59jLvDEWu9dk5VDOnWn3RtLjx+mX
         gJlpJCctn8YEVp20o8bRRIlg7vsmzDnIF+0wiB9rcInlISMUEQVmwJjjZGUzHcHO53uC
         tZbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267776; x=1797872576;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a29JgVlcn+7bGVOvK9cXgqxamfISLYMg8nCo6dWhotQ=;
        b=omVOdOOXjRqJAfsj7X5E1kWOAqrWsZzsS4aQbn2L2VznrkeD8rk/t84d3xmZLP0SIS
         41r350QuD3NLGXv4jXiIEi9NCrT8+Cm4CgJD+T3u1TcUzrhuPA1FPJkY26R5llIsnuV8
         awtsUtSKM5WR4YMBv373lMWKDsBQmsb/MLDeZG5MU8loqh2J1y5wrPtx70mRqGv/VzeG
         fEe9HffIwcbN7c004VilnBxez1WcW9Ip2jbSic7BrSqKM8isOlZF5E1jFcUr9bFtpXR+
         8NKmuzKNQbrHK+4NeDgaVR94GXqIHPJwfMQRWIZOR+ezBZmP8p9sKbmHydURX4h1+KJL
         S5Ig==
X-Forwarded-Encrypted: i=1; AL+hErHR8snqWZhU9XZJIRxlS5wvCydK5hzc6tOVGpFBBKbbP+Y0a1l4QEHJFnFu0YY387MeZ9YVhkMydsAARnQCZrA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Y9m2hn7cBUDXCoFdN0OLJc83a4Sx6GT/8cQ2YqXPLHH02+wiJ
	pAKS0zE2oaXZoyepij85SekuXVRmj8lOKOoJr4KlPESXrSSM9akAjrfP
X-Gm-Gg: AZFdTZdy8hBYcKWDh6/ZX0VStl9GEqJ+dRuowNxRhZmz4/zJ7SnEvefjBsZYPUYn4S5
	tof1H88O4uNnsCSE9bHxzA91PwdUwlfVxZb25Ya7LLZl5IZ5roasEmv5ZuLB1v26brTFHz2Sfpk
	J5m+izlX0+tcMLHps8BK88rYmgGFgDJeJSyvgeeD+Dz/UvSQnCiH6eHCK6Gf3rKTlViJdNKcUoU
	X7k41HP/4nFHo+ubsJc6QfIk3a3+WM5FhrVDFUfiCbp+f5mCO9px2EtAgPSauZNaLGJQL3DmTlK
	U88i8IhyvklMPu0tGYkvTqDg/9liiMZ66pC5zx2o33i6RgOUm+FIp1u6ZXh1AfmDi8tMBr9f2zz
	Cf1PyjXhwUTvTrD6Zg224Zw71z+LS3wGx02sgaBvcAlaS68HY75TrYmObmj3vUcx8ksSleB7H3g
	AZ3m9qwIF3onrLXbG+fopehUoQwEYDWbVbj8zHGnjikuV5huGdjphNY4E1UlJ2LYQ4k1ZrB7dhU
	xLy3z+38CwNOWx9R1khh1bYUtdz+9i25oYutuUhHmzfdsDkx0AsHhUG6Nu9Q+nKWz7zWwISwUBt
	uKvwEe2n961RuxaoKPXD4ms=
X-Received: by 2002:a05:7300:f10a:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-389fc803ae9mr7401655eec.1.1797267775247;
        Mon, 14 Dec 2026 09:02:55 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm29795295eec.26.2026.12.14.09.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:02:54 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: linux-riscv@lists.infradead.org
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Deepak Gupta <debug@rivosinc.com>,
	Zong Li <zong.li@sifive.com>,
	Jisheng Zhang <jszhang@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 0/2] riscv: release shadow stack on failed fork
Date: Mon, 14 Dec 2026 14:02:48 -0300
Message-ID: <20261214170250.341275-1-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RISC-V half of v3. The arm64 half landed (078e122f3bf0). Catalin said
this part should go through the riscv tree.

copy_thread() maps a CLONE_VM shadow stack. A later failure calls
exit_thread(), which riscv does not implement, so the VMA stays in the
parent's mm. The args->fn path (io_uring, vhost) inherits that base
and vm_munmap()s the parent's shadow stack on worker exit.

Zong Li sent the worker half and dropped it in favor of this series.
The only difference is set_active_shstk(p, 0). shstk_release() unmaps
from the base, so a zero base is enough.

v3: https://lore.kernel.org/linux-riscv/20261028154315.1272705-1-ivanrwcm25@gmail.com/

Iván Ezequiel Rodriguez (2):
  riscv/shstk: release shadow stack on failed fork
  selftests/riscv: shadow stack must not leak on a failed clone3

 arch/riscv/Kconfig                            |   1 +
 arch/riscv/kernel/process.c                   |   9 +
 tools/testing/selftests/riscv/cfi/Makefile    |   5 +-
 .../selftests/riscv/cfi/shstk-clone-pidfd.c   | 173 ++++++++++++++++++
 4 files changed, 187 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/riscv/cfi/shstk-clone-pidfd.c

-- 
2.43.0

