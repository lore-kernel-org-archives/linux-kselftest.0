Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615252;
	b=wOcC/KAwKcJRf6uEpw7hjOcjJYZz5c5Cn/3EDVjQvb6q8L0YeYEFpTX7ucZAxfXTmTLe
	 B5t65TgFbU33pKFELI5356ZbITuQIQiz33jNy7lL3P5EhG1DGTBBG1vJ3jiCDJ+7q9647
	 YuIEC0j/nRftEhvYjh0mKoVC0StaJzINSfG81VH3CLg/UzLZlgDf1Ss5NLTU7G2NjySEy
	 ivYibDiEMBBGWs9m3NLs4vNWiyq+zK+GkhLA1jWU6lzfwMNkq/J6Rg0nEBymPW8Pmsivj
	 PLU63jfYzlYaMn7ctYzWKP2pdPPnzWBljCTBbU7dcgeqFnIj7rp0T5CcZz0Qt2+vH/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615252;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WPEHap3lSaCN5n6RbuALwlUBGCNNh6IhSqybhoBfvu4=;
	b=zSaOwqb7+qvuCJAAVsuxSaUgoS4GOvMjhcLjxtj1cIQ/fFut0pUL/vY+kMCdd0SfgYTb
	 IZPFQrWSXUnpCbstQzIcKEi5/8lkCJu6XMNYGBo/JAMu8RtFSI0STj0AzpImIvO2WpFtI
	 SooxxZ9+WF646yzYaFNpJRZlz8yhXELh7cD7MWazyZSRBmyja2wlhGZ8XKWxrIASHne5N
	 wa3I1g+Y3t0QXduEKpNqtapIAdSyuB/VzKbvFRCSwDxpcxgkx/pUC8N8/eq/27cbsEKms
	 c5VncMLshYT8dMfoPZmEB6WJ+BqIKpB2kWnkY5H1yXguMeVmcVTWkee4HrO88rU2zMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlV0U3iu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11C1606A32D;
	Fri, 18 Dec 2026 17:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlV0U3iu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78E611F000D9;
	Fri, 18 Dec 2026 17:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615251;
	bh=WPEHap3lSaCN5n6RbuALwlUBGCNNh6IhSqybhoBfvu4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mlV0U3iuYGNuwtzvktTQTJH9mBkRwr11bvuhcLLnxNNe3dN5dZUqEr4UueqnJROca
	 6pAotAI1lQWiQ3ntpQLvU1X+FNhgLER+czFbW/WI0ZGjCKxLzL9WyWLRnQwNzsbYiO
	 sgKBoHVrvDD/2qYZ4fRFrppSNOkdXAB+J9m4TPHWL2Q2t6CntYdgAEERtcqa9Mq5jm
	 jQudRFF8n5XO+6YP12GQ5+bYsXagnycthMoW6+tNIsyQJejwWJiDrPo6WiJfIrAVqv
	 zBeyO7FlZwU3/+OyIlJFcgsnHHvl+IVkGrb/DNfCOEl0dlrSczbtQ3dm7Ld0ObfALu
	 r8v4aZm2H3IXQ==
Date: Fri, 18 Dec 2026 09:34:11 -0800
From: Kees Cook <kees@kernel.org>
To: Tao Cui <cui.tao@linux.dev>
Cc: seccomp@vger.kernel.org, linux-kselftest@vger.kernel.org,
	shuah@kernel.org, luto@amacapital.net, wad@chromium.org,
	xiyou.wangcong@gmail.com, sargun@sargun.me,
	linux-kernel@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
Subject: Re: [PATCH] selftests/seccomp: Cover missing filter flags and return
 actions
Message-ID: <1797578214.8df4a7dd7a054ff5@kernel.org>
References: <20261218065913.623033-1-cui.tao@linux.dev>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218065913.623033-1-cui.tao@linux.dev>

On Fri, Dec 18, 2026 at 02:59:13PM +0800, Tao Cui wrote:
> The test derives an unknown flag by shifting the last known flag
> left by one bit. This currently yields WAIT_KILLABLE_RECV, which
> returns EINVAL without NEW_LISTENER, so the test passes even though
> it is probing a known flag.

Ah, good catch! That last check is there to notice exactly this, and it
missed both flags.

With your patch, it would still miss the next flag that needs a listener.
Can you set NEW_LISTENER there, too?

	flag = flags[ARRAY_SIZE(flags) - 1] << 1;
	flag |= SECCOMP_FILTER_FLAG_NEW_LISTENER;

The kernel refuses unknown flags before it looks at combinations, so an
unknown one still gets EINVAL.

The rest looks good to me. Thanks!

-- 
Kees Cook
