Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912661;
	b=I17cE0pxGr9YPUElitOzY+KfuO39ckpFwqFvVrFZYQArlZH1mxfZq+XULjLMzYtXZrl/
	 3nMZ2HFKrKteCnARDS+0AtVmPjnwvaZ0e4RPxuOF8XE93HPSgpTKTvZzBmcZrHZ3fABQR
	 QsEkpBnUOuAVkwB3ga/nZtktCNCTqnrjcdQ8IZwBpUp4mmDFe8BZNX4hqDoZ+CN+SA6LF
	 1KMXMuZ4DA2H+wEgT/qEFzUxd1WqpsBY+K9M7uFocZe16ksVw5Z4WslrF0nS7K+ivDvWy
	 DEZbDuOVGKjIhdRCoUEBmzifumZCu12h50ap8FuS/4oOrBDGSkr+2bF4nkXyhhn1miA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912661;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VTZaSCXTKO3ZMoWDALzX93TvcVtzsPKpr+Q4Togq9uQ=;
	b=uxUa16eaCBcDXyD/p1s5/cKjR0v0w0sgPZCajCIxqqQLrlXByqBsEmg989lFH15DlXmL
	 QUoXkRdDkCsBa0CJjY9suhAo0g7ivVq9bYXDq7IJOG4vCM4OubxeyyG9FLoUwBaxtElex
	 Y3UT5kQWdxifOk34dbRHAazZfaEfBfvzZ7ReqiciySw8qCiTPQ9F+GRhzy6D+ZP3BLgPA
	 TG5xEGifZ4Uqj7jkgTMSkSX9UkurV8NujOOn7EpmQbrvD8DiPEIlV1l+HZdfAh+3xTH8M
	 EX18ZbWDTMRRAsT3fOh6Ridp17bzI10o8KbQN6oJoyXRhqtInM33XAjdr8Da/hdS4ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SzvUrSbm;
	arc=none smtp.remote-ip=95.215.58.87
Received: from mta1.migadu.com (out-87.mta1.migadu.com [95.215.58.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C7B2606A323
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 00:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C7B2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SzvUrSbm
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZnvMCjD7z/AlG5rzFN+RIRAp9UvTt1lSsuqYQKKGF/4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795912658; v=1; x=1796517458;
 b=SzvUrSbmYybbl8H09//0B/xa8EjWEzGaj69Eb7CpPMRy423H2GP9+NI4MzsFxQTYY5PimJf0
 7dPvPD2Oh5pxPv9BsR7zpyD0hBcZ0cBxlML4Sg/9hacKsJiX/bOBBY8CLG2feAMhCHdM14FE4xF
 vDzIo2ykBiU+ZL2zqedxRI5s=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bb599ccb995cb1ca;
	Sun, 29 Nov 2026 00:37:38 +0000
X-Mizu-Trace-ID: bb599ccb995cb1ca
X-Migadu-Flow: FLOW_OUT
Message-ID: <dce12ca1-5582-4076-bccc-bd8a0bb9ea9c@linux.dev>
Date: Sun, 29 Nov 2026 08:37:32 +0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/2] mm/damon/Kconfig: clarify kunit scope of kunit
 configs
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Brendan Higgins <brendan.higgins@linux.dev>,
 David Gow <davidgow@davidgow.net>, damon@lists.linux.dev,
 kunit-dev@googlegroups.com, linux-kselftest@vger.kernel.org,
 linux-mm@kvack.org
References: <20261128230153.590355-1-sj@kernel.org>
 <20261128230153.590355-3-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261128230153.590355-3-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi SJ,

On 2026/11/29 07:01, SJ Park wrote:
>  config DAMON_KUNIT_TEST
> -	bool "Test for damon" if !KUNIT_ALL_TESTS
> +	bool "Kunit tests for DAMON core" if !KUNIT_ALL_TESTS
            ^^^^^^^^

Just one nit, "Kunit" should be "KUnit" -- the other three prompts in
the same patch use "KUnit".

Other than that, LGTM.

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze
