Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122846;
	b=e378Wh7ZJLa6xyLK49EeeQCasGr/KnzxeJ74p9FWUTJeUui4V/nDhSuy7FdXrgEFBpXU
	 2acEAcrH3z1l5NZ4FfUCUfGj8fipBrGcBH5HM+RGO+XAj00h0SDLoP5vGGUzPlVm8tcMZ
	 a48DGC710uiLgcA4T7S+EBAKeHIjF4CAoKtLvqgGQsa3WKlnv2j9wP5N6QMUa3Pd3DsV5
	 XKlxE/jgmkZqS5vWCpHnkCMYog3q5HWsf+JrXA4ATIyZ6NPVZbzUoGf7rTg2WuO+ssBMn
	 BikB4CptTnKUc30Ky6Eu0/ZhhydnE4HYmDGxN2pwcxqGwXWLExrMiZGYBt0t9RXug5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122846;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=lBU6ghAi4CJarQv4zhJCrkXz766XPsSstcBcxP/Fslo=;
	b=faZDlbLfTP44g+GwBTmsyFBzA/hSicvR+12TfN9VaYLRShmDQC3TcafG5itEvFqvtXen
	 6+jIeFk/dIPBlXi+Mavr2V4SyCz29ogeyL7TRNSIzX9ZCBnSR9/JUfhEsQB54mbM/+3Lb
	 aSkx1zHOiOUw7GYnPpHWkXOAOe5ESCYythscw80ueXlQlRqSZNmNK0q6/mrUqwajYD0ek
	 DzuVCWqdYQTxFYDIX6g9RVBBzV2ZhdONlZJNeHFBlobmQqzMiJJ7T4RSY+ZPnfkhCuNyi
	 vx2KB/+9+QgGnywif5umWmbYPr398ntBgybewdG1OsPeHUglfEOt4WjWnNjsA9z+MMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=cPwi0xi3;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C488606A31F;
	Thu, 24 Dec 2026 14:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C488606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=cPwi0xi3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=lBU6ghAi4CJarQv4zhJCrkXz766XPsSstcBcxP/Fslo=; t=1798122845; x=2113482845; 
	b=cPwi0xi3TzIuEe3EyotclI08Z8WL2nBLVeuBRf6wQssVEwU7u7Ll/hRDfq9aem4D7+m0nXCHVds
	7juBTa0BsYfahn6rasA5BtG5/kR4pp2jkcZ2Wx3/J1mBS8khw+B2Efn1QHFTi1O+FsY19huWZCic2
	iU3F5HIh9t5H13AOBz5MZWkybqfQzSw202y9rykIv7L5+iBJHyEa3bUkd6t6uUbG5RBrixtd0fGsi
	sRAGquGcu7Qy6lqmTcFtcIhfRaMuXYWcXxF0jNmq0Pzg8IjA2V7SbaIcpANZK5tp8EST4omyU2tZ1
	3qfAXhrylX+2inb2ue9ltmq4h0enl4vUHYow==;
Received: from [177.62.247.34] (helo=[192.168.15.3])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <gpiccoli@igalia.com>)
	id 1xgjtK-00000009oWx-3B5D;
	Thu, 24 Dec 2026 15:34:02 +0100
Message-ID: <bc23c6fe-511b-d2f6-2612-db3af6c60d1d@igalia.com>
Date: Thu, 24 Dec 2026 11:33:59 -0300
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
Subject: Re: [PATCH 2/2] selftests: pstore: skip the frontends the kernel does
 not have
Content-Language: en-US
To: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 Tony Luck <tony.luck@intel.com>, Kees Cook <kees@kernel.org>,
 Shuah Khan <shuah@kernel.org>, "Guilherme G. Piccoli" <gpiccoli@igalia.com>
References: <20260925132914.3633554-1-eva.kurchatova@virtuozzo.com>
 <20260925132914.3633554-2-eva.kurchatova@virtuozzo.com>
From: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
In-Reply-To: <20260925132914.3633554-2-eva.kurchatova@virtuozzo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 25/09/2026 10:29, Eva Kurchatova wrote:
> The console and pmsg frontends are separate options from the backend:
> CONFIG_PSTORE_CONSOLE and CONFIG_PSTORE_PMSG can both be off on a kernel
> that registers one. pstore_tests checks for both regardless and fails
> where they are absent.
> 
> Report them as skips instead.
> 
> Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
> ---
>  tools/testing/selftests/pstore/pstore_tests | 18 ++++++++++++------
>  1 file changed, 12 insertions(+), 6 deletions(-)
> 

Hi Eva, thanks for this one as well!

It makes sense, though I'm curious about "pstore_post_reboot_tests" -
shouldn't we skip console/pmsg there as well? It seems the patch covers
the "first half" only, the pre-reboot portion.

Lemme know your thoughts, maybe there is a reason for doing that and I
just didn't parse it.
Cheers,


Guilherme
