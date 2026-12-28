Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487565;
	b=ILuPMC/SNNWDBAEvvepuhhelKIlurop+ATwr6fUfI+EvKdABpXkmdJneqYMv5r0vN4g1
	 SC8EIC2UV3HYGH1rjAO+QfiHvv0PRMlBKu4UPy/Ur2ABFjN723bdMe8ItHeomIQkih/89
	 hePpInhzKeyDFrE7/WTjkAd7dQ/GwZ5wvw/UP+0JAScas9N5V7czFP1gigPHNwactNkXA
	 JMaIVirWGd5U/V6iLCchIlT63dD4UlJpLNBnUkapA1O0YI4ovFvVTpEXJ9SmgR/AX8YnJ
	 pxcRqEmHlV627mcQkskYhVi5P8xzLE8hgFnt8WHh62w7dbg7NGeM8xf7+GObosGRigA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487565;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D6Y0lnz2hNKadU8Gqzf+Y0gWofGNNiwljNkFxl9cPtI=;
	b=X27LE54zmfXm+i21HtRrNbO4Ji2JFMS069i1mGhPFV/G/JYfbl9/g7BtVeeOuJXsQdSG
	 98G8eYik7srNfDt8tQLJ9nxdF1OUyguW+h5BXDJeFlrdAuDzCREQBd9kHOFwuaIgfp7EN
	 PUcftl2eVjexnIrRvPaxs6pdprCKyAtHsx5hHY/yvGPk6RLYUOhjHp1Zz692/r2/OIo1c
	 Ng2pOTJi9t+u0Wim89aHk1Axwy8vFwS5xpT9v6aE1kAalGoONRqgUsODZn+Hi5fG0flJC
	 QZ03Vrj1omPpcI4hDdntNoTr4RSgZypaVDWD5BfkrbOxaf0WV6seffvivbCr1N4V8vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2pn5wSxi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E67606A31F;
	Mon, 28 Dec 2026 19:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2pn5wSxi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02B3C1F000DA;
	Mon, 28 Dec 2026 19:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798487565;
	bh=D6Y0lnz2hNKadU8Gqzf+Y0gWofGNNiwljNkFxl9cPtI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=2pn5wSxiPE/lAhXsi/fLpO+elfbrldI+9ScFJTO/Qv3EEZ48B1DDdD4QrzilEJlbg
	 MqCmKY/I5awbGG9o2snRVgA9EZEiMsYEnr+hfQw6DyXVH6joxXLQpe8RO7W7i1Ikmb
	 HcaXt6+94IhFO9Mz9iqqCX24xxIctwVP4jHr0dtg=
Date: Mon, 28 Dec 2026 11:52:44 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Cc: shuah@kernel.org, kees@kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Aleksei Oladko
 <aleksey.oladko@virtuozzo.com>
Subject: Re: [PATCH v2] selftests: do not override CFLAGS set by the build
 environment
Message-Id: <20261228115244.44217272e6920de87e680ce9@linux-foundation.org>
In-Reply-To: <20261228103937.3796930-1-eva.kurchatova@virtuozzo.com>
References: <20261228103937.3796930-1-eva.kurchatova@virtuozzo.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 12:39:36 +0200 Eva Kurchatova <eva.kurchatova@virtuozzo.com> wrote:

> Some kselftests Makefiles assign CFLAGS using 'CFLAGS=...'
> which overrides any CFLAGS provided by the build environment.
> 
> If the environment set flags, overriding CFLAGS may result in
> inconsistent compiler and linker options and cause build failures,
> for example when building PIE binaries:

Thanks.  Sashiko reported a couple of significant-sounding things but
for some reason it doesn't appear to have sent out an email:

	https://sashiko.dev/#/patchset/20261228103937.3796930-1-eva.kurchatova@virtuozzo.com
