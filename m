Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.199.235.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148685;
	b=MzEccuAU7yirnGk05hn1E7wk0wWKYYh5dXhPIKQ+0Q8dHJyV7/X77TDiG7THYwiNwU9X
	 x5peW86pALmZgUzIK66F17wEB444h7RKIb1vZurAITraOPyOP4Jfz0scVFN13kcNRsjzD
	 SkKWJgPQxbPCWLiLazUqM604iaNpwkm0y8CeEsAgrm6FPWU7DOn3lRZOgp9X2FywuKsPP
	 N6oHg/WqM4u3dKJ/VBZCsV6XT73JeeY3HIlbvQoRYEH5wD5npcFR3AsjaOXgI3Zt2EY4U
	 2wRC2hA/VFySykseAurorPaogYKc0sr9fNKEyqc0ec9VLxQ7hqOkMlj4tL/2LlXU46Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148685;
	h=DMARC-Filter:Received:Received:DKIM-Filter:DKIM-Signature:
	 X-Virus-Scanned:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=N1VuToZSpr5AA3t0V00awSc+r0gqNy8evb/WjtAX35E=;
	b=Dl2kSmPMJK1hc9ojmMa+nZyXRsng2xjPcvLk/xxNBQk2i3oi0hLfBzThxXUZjni5oq4Z
	 hB8al+/TtnXozKUQ33FTW3n06Hr5QYcHngYR0u5ObJ74b1P4dvqT9WQ7VXCs0oI3ARhC1
	 MyFK03lDVbMrXzWGFmNJMXZEqhCkyRDPpxF2mUkbeSxoBAl/7bgZnpXFML+dRnUrBJ3OE
	 9NaFEjbGcoNEZUx5kDEKZMAcayJBk+hdtN2HGl4RdmbTtetAAvsN81WVrI+wymZTIvByb
	 m4bSBPvm6gcPvsb9NFAX1iNbHhwZcW366hUOIj2MVALDPtw3iqvx7K018Xy3pVwh6Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cirad.fr;
	spf=pass smtp.mailfrom=cirad.fr;
	dkim=pass header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=hsGplcew;
	arc=none smtp.remote-ip=194.199.235.221
Received: from retz.cirad.fr (retz.cirad.fr [194.199.235.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D62F3606A327;
	Tue,  1 Dec 2026 18:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D62F3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cirad.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cirad.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=hsGplcew
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id 3EFD720D4CB6;
	Tue,  1 Dec 2026 19:11:23 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id 10CF520D4CBF;
	Tue,  1 Dec 2026 19:11:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr 10CF520D4CBF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796148683;
	bh=N1VuToZSpr5AA3t0V00awSc+r0gqNy8evb/WjtAX35E=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=hsGplcew4YuIpkqFeg2X5k3u11WPBT2n13ahEnM2/g2PhngOe0OTFpwmBSUphZNUs
	 PYNo2vvFrw/U8sO6FnAwzPkupzpNmkEJcdMPzui/2uhBgtEw5Q6AU2vBSQjoMdXup1
	 avANge+9fOAryis3VnxKFqNMMCJ0zT0U1zIwScu6Lfhmn2qWmRHI0bKZu+xT2jzo9L
	 lhR1f82+H7ETMuOGSvO+GC+iA5HB06JOZbOcOdG+Frn6RUNsvwEepzxWCdWtHwqVed
	 2nhhVez54fmln/M0JIhRHcNQvNa0Bt+3bwW3GOnxKbng2tqFMys/W3VrTArEzzDVdA
	 Qd8bGxl9EA5Mg==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id 5asIUqZCFXuo; Tue,  1 Dec 2026 19:11:23 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 3D47820D4CBD;
	Tue,  1 Dec 2026 19:11:22 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Guodong Xu <guodong.xu@oss.qualcomm.com>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Radim Krcmar <rkrcmar@qti.qualcomm.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	Aurelien Jarno <aurelien@aurel32.net>,
	linux-kselftest@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v10 0/4] riscv: hwprobe: Expose RVA23U64 base behavior
Date: Tue,  1 Dec 2026 19:10:46 +0100
Message-ID: <20261201181104.1436476-4-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-rva23u64-hwprobe-v2-v10-0-bea130335fc4@oss.qualcomm.com>
References: <20261126-rva23u64-hwprobe-v2-v10-0-bea130335fc4@oss.qualcomm.com>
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
Content-Transfer-Encoding: quoted-printable

Hi Guodong,

Tested v10 on a Banana Pi BPI-F3 (SpacemiT K1, RVA22 with V), v7.4-rc5:
/proc/cpuinfo shows "isa bases: rv64ima" and hwprobe BASE_BEHAVIOR
returns IMA only, without RVA23U64, as expected for this SoC. The riscv
hwprobe selftests pass.
Testing done with the help of Claude (AI assistant).

Tested-by: Fr=C3=A9d=C3=A9ric Mah=C3=A9 <frederic.mahe@cirad.fr> # BPI-F3

Fr=C3=A9d=C3=A9ric
