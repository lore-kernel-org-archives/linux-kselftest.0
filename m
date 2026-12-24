Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122539;
	b=B4IS4y4wmtQ7N9UvvtmePSLRk3MTjjsvBeqdW7QBUDhojOdoSmxgO6Wjq15X9sqZumVq
	 EiXbLNujSBZ1NX9HMDlnufnKhQujHE9dCDAO3A6M3kTlORK3gUvNCOG2nHnIgvPVHfSSb
	 f/kGtHesrTLS/+oqBRBO/lV5DpNQfBS1r88Y+g2nIhU4b3eeyb2nIeQbn4JSuElnCb0Wn
	 1J0zXa0VZGGn3Z3ikmauuK3Ph/iKRGQzuOIf5ns0oaGCkQJrEiNCDJzTgWDt23LRv1P+I
	 ZsG6N8M0fFn2ahJSAZ5qY6/vKpcbNdZo7mhCDYMpXz/ovG5pnhhNcOD2y/k2tKtZbbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122539;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ThmqALrF3iXG58YHkkg+fo09qeZOFa3YfyeW3GtgEYM=;
	b=FEu4wYuRW2dM3WPfcROyxgA7i2e0/0aey1fwEhcAddoDwhkY0T8GFMAU36MjLoQkhXcV
	 8E+buvbFNBSlL9TiGyYSijSx+xlK+E00SLYcqlmxal6TCtll0fUdfHJcD1rHwOXr0qcP8
	 yY0vejxycVhrLBCIOAd9gS28djV5n0S+IPBWuc7l+0+hvAshvT991A9CUimhlUUCl0RBJ
	 jvsY5bHYcFSrCh8JaZ+WRDctnU7YbYdiwneyQvrfHFlL0knIfM5klO98cQUVeg2rld3cy
	 1UVds9F0oQtOIC17EVQbzZT9EIBEAEy7VzYa1/Ta7Iqz4PnJGDLX0b5aTe8llop2+/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=GZkCzDty;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD73606A321;
	Thu, 24 Dec 2026 14:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD73606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=GZkCzDty
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=ThmqALrF3iXG58YHkkg+fo09qeZOFa3YfyeW3GtgEYM=; t=1798122537; x=2113482537; 
	b=GZkCzDty+QVSEgM8Y/UxkR6J4hoCu/HFF72P3mIyNj8yvgQBvkX5ovTFL3FdL9JUEGxWk7glnZg
	aYpqaX5VGX3TgyH85zy9Kd3vMbqV0E35rDxBzzreberww+HTTc7nCsvOorqixfQ/XGSCPJQIL5YPc
	cOs10DkUBB00qNsM02kudQrQV2zzhkAvPTzck7h2fE3h2jwsBUNhnOsFjREcwfutUdLW8ezkRUmVQ
	OXb1bIlBr3mjD+4JXZP+STo3wJiwq+8kJqMUWE0Oj8SS+px/QGx4cpsGnYtgvOegPH2Ec8NHXj+Tq
	ApXkhWxjbvCapB1imsOT9se253cPwwZxSYrw==;
Received: from [177.62.247.34] (helo=[192.168.15.3])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <gpiccoli@igalia.com>)
	id 1xgjoM-00000009oUE-0Khq;
	Thu, 24 Dec 2026 15:28:54 +0100
Message-ID: <d4a8a6f6-5a98-20b2-e1f5-3ba3479c264e@igalia.com>
Date: Thu, 24 Dec 2026 11:28:49 -0300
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
Subject: Re: [PATCH 1/2] selftests: pstore: skip when no backend is registered
To: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Cc: linux-kernel@vger.kernel.org, Tony Luck <tony.luck@intel.com>,
 Kees Cook <kees@kernel.org>, Shuah Khan <shuah@kernel.org>,
 linux-kselftest@vger.kernel.org, "Guilherme G. Piccoli" <gpiccoli@igalia.com>
References: <20260925132914.3633554-1-eva.kurchatova@virtuozzo.com>
Content-Language: en-US
From: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
In-Reply-To: <20260925132914.3633554-1-eva.kurchatova@virtuozzo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 25/09/2026 10:29, Eva Kurchatova wrote:
> An unregistered pstore backend reads back "(null)", and every later
> check fails. This also contradicts the pstore_crash_test documentation.
> 
> pstore_crash_test has carried the comment
> 
>   # exit if pstore backend is not registered
> 
> Fix by skipping an unregistered backend in common_tests.
> 
> Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>

Hi Eva, thanks for the patch!
This one looks very straightforward, so feel free to add my:

Reviewed-by: Guilherme G. Piccoli <gpiccoli@igalia.com>

Cheers!
