Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192974;
	b=pS1KPswM/cVx0No1ktitU0u6aJcJvQ9XDRLTOu8ThmW+nMk08xSobLoQ+tGgsklQK7uu
	 oD7pw/7yJvHxh9mFayms2MHAxYZGHr9ably+kyJx2hJirNLK/jJziGxDo/T7okEb+Gf4d
	 HJblToSDw6a0ObZVtncATiNL3FBWDFDwanjk0XIWOg+e89hiYC0xTKvm8VHwPX9oqxk09
	 OnXdhI33atmhmGhGsMButzSVZxNx0uGQ4jKC84rCY6zifSJHaeKFefcnmEDn2QmywWA0y
	 Juu0LUPaWtJLWSNqe71Tnct/YmwcJBV2DndilyPoqwMV8Z2HP3LbYZD72utEsJOBD1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192974;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=UYLQWlU8B4XIkYEDMU6Dkj96Zml9aBn/frxf8A8mOW4=;
	b=MbLzvc1selGS63/dJv0RVuglLXPXR9S87VZMvQd+4Btg8WwjojVEIgk0ZoS1yenLvW0e
	 4EzeKwB15XTMK7FBy37Bp+/U83OJ8OX2CaLtYS8/xUIuhOayRi8yo/veNIuA7WIZnvGp3
	 bONxrmTOVPYKCQQ2uPfy/rE4YO/VHZW/fXX3oRVSgaI/2mp4EdvDd0ZElwiiBwtSXn4/D
	 +bttTlcXCdBzOlOdd9KV9giInRiKaN4tuuSQbN5oXR3bYb7ytRjn30ecZrQbquy07Ufry
	 mLDBR3U72cfDmGh3kxDz13mgeb0ST88gedBQ7rjhonff+yXzO+Mj+raqafIPBeoYlSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDCMCN+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3E39606A31D;
	Sun, 13 Dec 2026 20:16:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDCMCN+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D36161F00936;
	Sun, 13 Dec 2026 20:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192973;
	bh=UYLQWlU8B4XIkYEDMU6Dkj96Zml9aBn/frxf8A8mOW4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MDCMCN+Qzou9UCRkGkg+yYRdg2EBgzsaRX/VE99/3dwjfgjmb4i5zHQvVW3DRgDam
	 xlYg4iPOElEh/cnLWws0GhBLTivMW/BjR7xZ+5cUxr8wD8X40+CjdqmBpezsYsSIR0
	 /QCKSN4cN2SyDS6JnJ5uj7ZULWs1EP3W0IxYL96w/urvXi5buQ25/rXPZE4R3sXd8a
	 NoQRuljVmb/MeJM17x0s+ylEjj9GTbI9UQWn1/6GsHhPojxFUS++h5t1mybexxnOSy
	 4peztLfDoeRbT6BJSrbJhG10/y2wW8jhJf1dl0Bo+BPgE+ekwMWWA+X5F7O1ANi/kI
	 I9KU8oC/dRB+A==
Date: Sun, 13 Dec 2026 20:16:08 +0000
From: Will Deacon <will@kernel.org>
To: =?iso-8859-1?Q?Iv=E1n?= Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Brown <broonie@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/1] selftests/arm64: GCS must survive io_uring SQPOLL
 worker exit
Message-ID: <ax79COjyauYh-aWI@willie-the-truck>
References: <179330742036.2531571.12603232226357262067.b4-ty@b4>
 <20261030170046.439736-1-ivanrwcm25@gmail.com>
 <20261030170046.439736-2-ivanrwcm25@gmail.com>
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
In-Reply-To: <20261030170046.439736-2-ivanrwcm25@gmail.com>

On Fri, Oct 30, 2026 at 02:00:46PM -0300, Iván Ezequiel Rodriguez wrote:
> SQPOLL threads are create_io_thread() workers (args->fn + CLONE_VM).
> They inherit GCS tracking via arch_dup_task_struct(); without
> gcs_reset_thread() their exit runs gcs_free() on the parent's stack.
> 
> Create a SQPOLL ring, wait for iou-sqp-* to appear and leave
> /proc/self/task (close only queues async teardown), then check the
> parent ss VMA count is unchanged. QEMU: pass with the reset, SIGSEGV
> without it.
> 
> Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
> ---
>  tools/testing/selftests/arm64/gcs/Makefile    |   2 +-
>  .../selftests/arm64/gcs/gcs-uring-worker.c    | 254 ++++++++++++++++++
>  2 files changed, 255 insertions(+), 1 deletion(-)
>  create mode 100644 tools/testing/selftests/arm64/gcs/gcs-uring-worker.c


I couldn't persuade b4 to extract this from the thread, but I've picked
it up in the arm64 tree.

Thanks,

Will
