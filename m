Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397047;
	b=15HJ4o8QOBjnk0rotomN3SAF7Bnx8NAI4rlY8tnGR+HRYPR3ts/3BMlcGJalqmhLZAwd
	 4XoHFa0yPucIB0Ra6UocNhbRIgayBJWVk3UQKXaMRYahP0P+6kqrECcawJDdr/ntFG3Gb
	 tEVbYUqT7m3hXcMAd7tzQ4XVfZcLxP5JQMZCvF24aQjeM7wK37OZChSn9hC9kJHFuhqUG
	 WdQ6tyzJeeUrPbEBJffufc3zwc8iUbomin2hMYCfYKPz9sMwl7Ph7Gsr4Zy/MYm6R27n2
	 6Vrxl6qC22tu6RdiZSSTuUr9h+MpUp4LA47PnTClbtf7tT53UjRnVyamMuYJfQT50yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=oYlVDu9eO4IL8jy0wPc2O8aR9sty4qaq9+jgWWInhos=;
	b=bPXcdgeP/AEOiOto/r5Za3KYVyPYyaGrEwVIsQMwJZJ9EMCKVoruleW3DQryEwOERQXx
	 TGQMCPUNpwj4f+fOemt7u7M1aOS1bteR0QtQsrU4plIO3nKiSUM9QFboHri1UnoaBbetP
	 SoMBf/g2qBGj9mTxDMwlA3XxvTiSqqorN9PEyl1edBWgDR9NdgdowdLoUvWLCrvl4Od1x
	 v75S06RX0eDCvgUsQ70t4Buh7dY3y3meMbuRHB7TSTLKqrOo6rsgSGSxmlX5jzre/x2UD
	 rpeUfso/qDRr1crAhX5lqmSbgARyQijIFztMYfQAiF3P6csti6vxq8lBmVHeXpa8eFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzTMtpdT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061DB606A32C;
	Fri,  4 Dec 2026 15:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FzTMtpdT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C04E31F000CE;
	Fri,  4 Dec 2026 15:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397046;
	bh=oYlVDu9eO4IL8jy0wPc2O8aR9sty4qaq9+jgWWInhos=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=FzTMtpdTodcFS68pk4l8kFjKKmfvDBrj0d2qzXQF8HoFpsrtHJtrkcIW0EbUOg98D
	 VxKf9sCAKNnVH5wQgV8z4KkbGRGQA25GNVpwyXFm8/9AmpFAyA4ewVM2Vxm6VB+84N
	 5uMsg/nx45ccZ8dblf2QZ0I5w9Xts5jEIDKVmgT+Nflic53ep716fS9gs1dfORTWvP
	 W5aqrGDH8TftHcMrwj0yU5XRpUr3ArXdLqxObiv8BN2bUiY+xQqRccqxSxdzb1oNn8
	 vQRgEV5lq4nLSahSgSQbEK5EeRni7K3fkkYK1pJnfjc7iJqaesyQmgSn3ql/9Mf3Gd
	 l4uql4VTcR9PQ==
From: Pratyush Yadav <pratyush@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>,  Pasha Tatashin
 <pasha.tatashin@soleen.com>,  Pratyush Yadav <pratyush@kernel.org>,  Chris
 Down <chris@chrisdown.name>,  Shuah Khan <shuah@kernel.org>,
  kexec@lists.infradead.org,  linux-kselftest@vger.kernel.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/liveupdate: include <termios.h> for TCGETS
In-Reply-To: <20261204123303.3067471-1-sashal@kernel.org> (Sasha Levin's
	message of "Fri, 4 Dec 2026 07:33:03 -0500")
References: <20261204123303.3067471-1-sashal@kernel.org>
Date: Fri, 04 Dec 2026 15:10:43 +0000
Message-ID: <2vxzik19t72k.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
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

On Fri, Dec 04 2026, Sasha Levin wrote:

> The unknown_ioctl_number test passes TCGETS to a session fd. On powerpc
> TCGETS is _IOR('t', 19, struct termios), and nothing that liveupdate.c
> includes declares struct termios, so the test does not build there:
>
>   liveupdate.c:560:37: error: invalid application of 'sizeof' to
>     incomplete type 'struct termios'
>
> Include <termios.h>. The test only needs a command that is not a
> liveupdate ioctl, so it does not matter that glibc's struct termios is
> larger than the kernel's on powerpc.
>
> Fixes: 6f8be8fa8e6f ("selftests/liveupdate: Test ENOTTY for unknown ioctl numbers")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Pratyush Yadav <pratyush@kernel.org>

[...]

-- 
Regards,
Pratyush Yadav
