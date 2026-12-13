Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168202;
	b=D/EmbFWE758DfHjwOcEeCROCaqk1aJvtTO5uQH3EtGhUM0U3uT6CtyUzdsneZ9CRlbO1
	 LjIQd9ydEmgnxU4Yf2yqcQXrPlmPme/kb20EZ6KF4xrELB7aeogacbGAsTtCFnBTJGWsT
	 pz/5m4QTnEHXsfU99URpniKk3YHcpwZ6r3aU1Zk3lJKFFAwk3a6UVcOBGDcwD5HB/vzN1
	 Ad2z6WP8yZ1NCKb9uwncjgYEy3gaIWB2Ti2Mn2x/JLEb6rzDrTQtXl5gfrrFodx6Xn7+e
	 gWLiIpFiAaSp3ZTIaFE8ucB9Zrxb3LLQIMI0t6qlOmJm8wQ1p0pOcFfQcgqSu5WUuXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168202;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wj2KD+xqoI/O10Xe+OwJABsoMn/0jAYIGn3uZVMl49A=;
	b=avsNS3/KMpCwb2MXVQVpYBdB/6CQ5DTJA8C8yP661cLjGAvZeN7hMadtS8l8g04j9T5/
	 MT1Y6eXbiGH4GOR3/019GCKZsfXKbue6KrHci/Jzf5EsbWYBozjJwxPMEknTboq5q4nBf
	 OGVxidybAxQ9wUQ0Z6fwB7d411S+BRb3L+gwQQTZiHtttuIWMhEVEAbav4Qd4wzi9genF
	 lV36ZaFKqLaEp5SXHtTyJ0sfdOEueijJ0GSkf7oA6vNQQvTBR0bxcqUdsB+EmcYXgsAsn
	 gMGExCWI29d/W/lT7O/h9P5wjlGTuTlvjqk4v02krjtjwgJr1t9U0g9UTFm42QsR2MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KX7/+bPS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580D8606A336;
	Sun, 13 Dec 2026 13:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KX7/+bPS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B16B1F0156D;
	Sun, 13 Dec 2026 13:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168201;
	bh=wj2KD+xqoI/O10Xe+OwJABsoMn/0jAYIGn3uZVMl49A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KX7/+bPSRi7lhtOGwC2RcS+qy9fdHrSF+y+im90C1+Z8XjQKgvkYnlXGRNoSLOIjN
	 smDxG5IrwJ2WaU5CmjEYo/I/5dLbJs8L2pQKMLIKCFz98ep/B9uQiNyDCT5UwQyqJJ
	 x0cEOTkkaaaPWM+NFzqJmkNuK5UHd8yvWvfyiboJmRQJsmtAJxKlrvmvxBogkClybM
	 C8fPSTNHaDk9XPvawtVnnyB9tdOqlMvqJjWLovqivJ2zPyIRk2dIOg/FadK+0W7auv
	 sBmm0mi0FHpC7Z/tljIBim2suUPoF2mhXYoZVGjn9nH/nDCTkV9W14vrDZRWaBwJz+
	 DGNUv2H4LjJkg==
From: Will Deacon <will@kernel.org>
To: shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests: breakpoints: Ignore breakpoint_test_arm64
Date: Sun, 13 Dec 2026 13:22:39 +0000
Message-ID: <179710972255.3079162.4689600375839052198.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261102095003.2940560-1-fuad.tabba@linux.dev>
References: <20261102095003.2940560-1-fuad.tabba@linux.dev>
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
Content-Transfer-Encoding: 8bit

On Mon, 02 Nov 2026 09:50:03 +0000, Fuad Tabba wrote:
> The arm64 build target was added without a matching .gitignore entry,
> so a build leaves breakpoint_test_arm64 showing up as untracked.
> 
> 

Applied to arm64 (for-next/selftests), thanks!

[1/1] selftests: breakpoints: Ignore breakpoint_test_arm64
      https://git.kernel.org/arm64/c/16d28465c36a

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
