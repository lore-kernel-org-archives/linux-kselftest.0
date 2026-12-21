Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858652;
	b=FfT6KxVpx2za0dVpvsAR9YPWQwr2mQkYipujvtSnHODL65sYzkngtzDGAfx1dJ56SLdX
	 AwphAA+ZqqOlAbj3rJnEgwrEPFM3wgq6T0Aik54YeZcFG1YDvthJWnGNEa/md4Cgbecwz
	 UpvJd0oPMvuFuSBZLJYCHFNBUctMqye/urLu0lKzo1WQwSq6GnBwI8cpsCvXzZP3P8VZq
	 CEXF+JLvQ7H0BziGC60kICtfXClVcbFAzzjDc+LIAA2wi2u1QED4Jy6W8qSU7iuhWIXBk
	 kf8SbWDQg+nPjB5gNADYgDlP3sG6MpFnwfKpHkgv6oIrruEvUBs59Vs3YuaPXqW0kEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=0QiaDzrEut4NbnXFGj/wIX93BLdfHyrncHdkfGS5ZJ4=;
	b=3E2qt7D0p/2x+/IifmTDOP/E9IVAXPBm48/3ZwE/j5psBC+rKjv6tbydBcRjWsDx1UT/
	 woy/OMuH5x84iWA4OOl/5rleCMbzfM4ZxrP4mpj28Gv/tAV3NgUhZg/Ythf7mWVyyTlb8
	 r014hBdY2ojSpxcB8ngoRwViZynnEd3yfOvWbnQ9ZvxBaVTsEgQATRa5adbQos8JOdmh1
	 S2zbQuvH0Az9o4/SAG9/87F0PF4Aasq9omQWRWARpQ1Q08LXZqLnWwja2WZmpeD5MEYpW
	 O0IrbpH+2Q+7iQsZ+sREpXdnzXVreuberA5Xo8t0Wa30HdzxsOmU96EQU08T7LT30ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giDBRCuD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EDD606A333;
	Mon, 21 Dec 2026 13:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giDBRCuD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261411F000D9;
	Mon, 21 Dec 2026 13:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858652;
	bh=0QiaDzrEut4NbnXFGj/wIX93BLdfHyrncHdkfGS5ZJ4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=giDBRCuD6mFYjcyEmcxSsWh4sJjfPTMxsEYb4O8YPz4f7+xiajO+jk0KqrqZSX44n
	 X+fgggvN3O/Yw4lg135CL6DgIC+YzHfHt0NJdhY3HTx3xqeGtW3FiGUxRFIyVEdgX5
	 jZcGnlY6UqUvn19cwqVlyPVoB4+9KrbMQGHr37VNpoNxn2b6jNvETgB8bJoQkSSzhN
	 u5geFCFx4GXKZ+a4XZ26TvIzd6Zu39Q2TTNbyeG7ECw/ItquMlahsHBKxjs3FTbFNj
	 Sfx+aSzxhcUVCMUXiWmtCXku9+HpmxOZHp6QymtEsHWTAPPZ2ui0cIwTGrFcycW9zY
	 hTPtkPY2xoH4Q==
From: Pratyush Yadav <pratyush@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>,  Mike Rapoport <rppt@kernel.org>,
  Pratyush Yadav <pratyush@kernel.org>,  Alexander Graf <graf@amazon.com>,
  Baoquan He <baoquan.he@linux.dev>,  Jonathan Corbet <corbet@lwn.net>,
  Shuah Khan <skhan@linuxfoundation.org>,  liveupdate@lists.linux.dev,
  linux-mm@kvack.org,  linux-kernel@vger.kernel.org,
  linux-doc@vger.kernel.org,  linux-kselftest@vger.kernel.org,
  kernel-team@meta.com,  Breno Leitao <leitao@debian.org>,
  sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/8] kho: reclaim the metadata page left reserved
 after kexec
In-Reply-To: <305c0baf2b275db438dd4193136b03b3863094e2.1797802756.git.chris@chrisdown.name>
	(Chris Down's message of "Sun, 20 Dec 2026 13:41:16 -0800")
References: <cover.1797802756.git.chris@chrisdown.name>
	<305c0baf2b275db438dd4193136b03b3863094e2.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 13:10:47 +0000
Message-ID: <2vxzbj6e6ap4.fsf@kernel.org>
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

On Sun, Dec 20 2026, Chris Down wrote:

> After a KHO kexec, the new kernel keeps the page holding the previous
> kernel's kexec metadata reserved for as long as it runs. It only needs
> the page once, since kho_in_kexec_metadata() copies the previous release
> and the kexec count out of it at boot, and nothing reads it again.
>
> Free it with kho_restore_free() once copying is complete.
>
> Tested-by: Breno Leitao <leitao@debian.org>
> Reviewed-by: Pasha Tatashin <pasha.tatashin@soleen.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>

[...]

-- 
Regards,
Pratyush Yadav
