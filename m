Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797106024;
	b=4nqd0zGs3YRBdkUZOq6vfQKrOaIIIRjaY6WcwG+GQModmrR87aU4qMgYHjxS1wgcWpEI
	 NkdfH+iaRaOVOC0103Q4EpuAF5qxuPNQdcwzfoicDL6Py2zkWv33WynZExTofOGMpUcLA
	 8k82bBJYfQDcGibJ3xRo3nMDFcPGusbVTy4P9gQlo092Cgs3rDIUcj7uT6J8AXw8lpjF+
	 j+9ylvGCdqKxz1YEgCI/amYnU/LiRf52x+YlNdH1y8mYt/l9/Urke62IghT1nn1gTEomf
	 NXGtRp3Nv06gPTnWuZ2D6kMyHurHoBeqWq0vx+xMVByt3XnxuhNavdjYGjbpbrwiQtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797106024;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=1kMJ9xJLm9p5SnDI6lbUwKfd5nHFM3tV9cY/VT+BpS8=;
	b=F0LXK5bXKAluGjNenl6u0CdojnM+iT/ASM/ormBsvjUVp9knQ6RwHA8rappXEdQj3IfX
	 dCMnGzJgqFy0qplLjep5NGBi7pfdlqxgCd9xoQF8p1UDHhDAekWFohC5nGe3GBL5GGxQf
	 ta5FWBeJCHnzKxNHL6XiMBLN4iTZn0desZntDY8v0whR3lZ3jlsaztnHxbRKTIxt+CUFn
	 uol0Kps0FyaN4JVM7WAuMYM7esUyLz90K3y17JuCfHg86xDIepCzo5GMvH0Xf7MOkiNrd
	 88yG3jbyHkNrClPj9by78HdjTVoHQtIdru903HsV+Y4WTiQ9HcNJrEKgD92SZusBwHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouveQIUL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D522A606A31A;
	Sat, 12 Dec 2026 20:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouveQIUL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8071F00936;
	Sat, 12 Dec 2026 20:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797106024;
	bh=1kMJ9xJLm9p5SnDI6lbUwKfd5nHFM3tV9cY/VT+BpS8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ouveQIULiF7CdpjpussurgMilKvGNIdnWYS9F2YpFCn7X3+6ct8WGNVWl5EcVusbS
	 H0bmFN4Eh3OjLLLbeodiJM+1hL3MGt9Rz4CmhpSxBZCVU6+fsK30DoXeVb0F6LGnYa
	 MXGpHL9nrF9keN5rv7NBxr9ksEgjk9DlEzpypjU88c7XV6FLL5piJ3lNDwJN0fgkys
	 pZ2WRlQgkaBxmtvfQMo1NOSs6IZV138Sn6hsLusNt1n0PeIJTU82JyCw9SIXlGY3SN
	 B9B912UtSClM6/hGxwPIuUoywYbljhoHQu16rKrL8kzAaMruiCTVtd5jBzcww5qeUN
	 /+/xgUJZz6zmw==
Date: Sat, 12 Dec 2026 13:07:02 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Guodong Xu <guodong.xu@oss.qualcomm.com>
cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
    Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
    Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
    Randy Dunlap <rdunlap@infradead.org>, 
    Radim Krcmar <rkrcmar@qti.qualcomm.com>, 
    Florian Weimer <fweimer@redhat.com>, linux-doc@vger.kernel.org, 
    Andy Chiu <tchiu@tenstorrent.com>, Mark Harris <mark.hsj@gmail.com>, 
    linux-kernel@vger.kernel.org, Conor Dooley <conor@kernel.org>, 
    Andrew Jones <andrew.jones@linux.dev>, linux-kselftest@vger.kernel.org, 
    Paul Walmsley <paul.walmsley@sifive.com>, linux-riscv@lists.infradead.org, 
    Peter Bergner <bergner@oss.tenstorrent.com>, 
    Aurelien Jarno <aurelien@aurel32.net>, 
    Zihong Yao <zihong.plct@isrc.iscas.ac.cn>
Subject: Re: [PATCH v10 0/4] riscv: hwprobe: Expose RVA23U64 base behavior
In-Reply-To: <20261126-rva23u64-hwprobe-v2-v10-0-bea130335fc4@oss.qualcomm.com>
Message-ID: <5de4e7a4-37c6-ce3e-c2d5-6fb82595fe4a@kernel.org>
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
Content-Type: text/plain; charset=US-ASCII

On Thu, 26 Nov 2026, Guodong Xu wrote:

> This series builds on Andrew Jones's earlier RFC [1]. It lets userspace
> check for RVA23U64 conformance in one call, instead of walking hwprobe +
> prctl across every mandatory extension.
> 
> The series adds a small framework that resolves profile-class bases
> (currently RVA23U64) from the kernel's ISA extension bitmap at init time,
> and surfaces the result, together with the IMA base, through
> /proc/cpuinfo. hwprobe reports the same bases, derived from its own
> extension keys, so that they follow what the kernel enables for user
> mode. Later patches can add other bases, such as RVA20U64 or RVA23S64,
> without changes to the surrounding code.
> 
> One change since v9.
> 
> >From Radim's review of v9 3/4 [3]:
> - hwprobe no longer reads the isa_bases bitmap. RVA23U64 is reported
>   when PMLEN=7 is selectable and all RVA23U64 mandatory extensions are
>   reported in IMA_EXT_0 and IMA_EXT_1 (I, M and A are the IMA base, and
>   Zicsr is implied by F). The bit therefore follows any fix to the
>   extension keys, including the host-wide rules in Radim's series [4],
>   with no second copy of those conditions in hwprobe.
> 
> Part of me is a little concerned about the hardcoded masks,
> RVA23U64_EXT0 and RVA23U64_EXT1: they are an exhaustive list of the
> RVA23U64 mandatory extensions, and another exhaustive list, as
> __set_bit() calls on RISCV_ISA_EXT_* bits, already exists in
> riscv_set_isa_bases() in cpufeature.c (patch 1). Merging the two into
> one source is not straightforward. But as said, RVA23 is ratified and
> no further change to the list is expected, so I tend to keep them as
> they are in v10.
> 
> Unless someone has a different opinion; please speak up.
> 
> With that, series outline (v10):
> 
>    1:  cpufeature: per-hart and host-wide isa_bases bitmaps; RVA23U64
>        detection for /proc/cpuinfo lives here.
>    2:  /proc/cpuinfo: print "isa bases:" and "hart isa bases:", e.g.
>        "rv64ima rva23u64".
>    3:  hwprobe: expose RVA23U64 as RISCV_HWPROBE_BASE_BEHAVIOR_RVA23U64,
>        derived from the IMA_EXT_0/IMA_EXT_1 bits and PMLEN.
>    4:  hwprobe.rst: note on what "supported" means for a hwprobe bit.
> 
> Note: patch 4 states the rule for all hwprobe keys, but some keys only
> follow it with Radim's series [4], such as the Zicbom/Zicboz keys.

Thanks, queued for v7.5.



- Paul
