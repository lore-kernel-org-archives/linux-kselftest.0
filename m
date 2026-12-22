Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968498;
	b=4jLkfA5eUWZ7I5yaO2YZ1kLcIhRMA1bylD0tfWu3CZyKjeJyHhOp/62p/ZgFCN+EfNsn
	 DGawVnfqmOogqiroSpY54k4iLUeTnki6MUVw3DH9NsAYn3Iszf1Ss00UMt+9+u6B/ZVFR
	 EMq6wN4mcs0JyhGCiS3DFh152ImxAsAuXkixG4ISECOsbs9F4AXMungcPoC9hdXK9Uo6R
	 K0Q5Vi2PD4WpBlEMjn4kihlLy0Xa45IldU6Fkggwf1YGEyuRdJCait9wajC5X0T5PV4HB
	 tlr15k2nkWufBmMmXZzKsUf35i7TmLJRPwd12YZjemQEPzZSbE8OV6UEiyL2lqsOG1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VhwZECB0DE1phxB2IAnCq49xb0RzAQ1KLe+0W7M8Ags=;
	b=ZIZgRckhzJRv0kstR3Sfx/22ou9Fq9w5e/O7OXZnOsWDg2jxL+wKg2wwSMscsqOP1ynh
	 ztfRDePmGvPmpoetQ+oFFxR/wd8whef5zuPjoJaGrdbH/2tlv/A7YJpHDuxnoF9A26hTq
	 5M2U2EbyAP5TAa2LB/QVB25Jkf2Bh/BBum+rEnqyQGIk9aZ4tGlPWSZBovFCEnf3an4DT
	 FcBC4CwZH1d94Yq8KUPEqn1pAqNEwau5Zh8iE/6w6zHROeFpvkwPs61eAOJiyWfun00z9
	 ZiqOtw9nG8lDq0YbNMXYJ4AeisXTv9FiyCNyoWDGWpjnl6RfuSRZ0zfRlREoCf0qYSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tALBXtLj;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4694F606A333
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 19:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4694F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tALBXtLj
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so2711376eec.1
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 11:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797968496; x=1798573296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VhwZECB0DE1phxB2IAnCq49xb0RzAQ1KLe+0W7M8Ags=;
        b=tALBXtLjMtCizwIdnWUcENQgiGKeojfY0M1wY17ei+ooRwwh54lB6VNrP3MbFHzbG3
         FpUSvlBBTI00VG43Ywk7WXLhHzgGG2+FX/j5rcONXMRlr3RqJ/CahjnRZPVhpr2MHRoK
         9jlBAD5JeTW15cuj6V3P6+VBoY5VsAZOU+rPPcBqpv3KoGA1XWqQPhd2uKIkGmFSCAVI
         ZdNLy3D5YnbkiyfyC8oUac4CgQT+D5l+2k2lrbC4oaYx3hh3wWsVW/NipQ4dsBj7SSQg
         VZeUf0lJrDVHHo7YOboQwvdaavW19xyMlfd4L9gWzEHCGxC2fUZS6bx+2cStQ33pqyO8
         opWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797968496; x=1798573296;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VhwZECB0DE1phxB2IAnCq49xb0RzAQ1KLe+0W7M8Ags=;
        b=X96DH6rcbjW4t3AB/ey+x1BW/nFdKlcsD3Hv0hCrxBcMYNArXal0w7oBNY5AKPsvKT
         lVkhKCQ0sHIKBEHFeU3LTzZL1r3zSXa9sHCZkPKqcCLin5AwaZTygBgqzDnhAbsi9jRt
         L8Y/j6VOGgTYAyp4psnUoRs4d1oQtpT8JNq8SWfjvNmrFnaUxrUOpct9zYFdjYNHAT1J
         yYDdiQO9m+LTjOiTcvFbKLtfviDI/DL1Sg7973R20oLcIAzdOEdB+OW5ONELNPteNop+
         jTTFfGnIOMZfUPaOM9u2MdjqGDYAceojNl1STu3AYSaWo3P4AKIb4zO9D3fdVv6oLNEV
         VmqQ==
X-Forwarded-Encrypted: i=1; AL+hErHQOuE7stzUUvLxAnwvLV3VVvvyvOLJmKFq7kGIb+vmmJTLBr/rrzB12mV493+4Jq9Yk1qUP6OP5Jps1HIW8Qs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeOqG7+bIZW1Ap/4xn3EkOMwTtW5+ui5oWr/0GnR0Za9NN0dqE
	Xc0dT0wYyk8A45baoZXoYt+GZpaBmZGytZkbQgaX1dn9aD4EameRnRljifa3B6cUniU=
X-Gm-Gg: AZFdTZcec3XBm9VauTMtM2Angb5tjJKVFaFf7VCAevBQh+iJgCCGTDSkfKLM8iYRX9O
	o5Frslojkp3GozRPuzEPi75ot5Qbnw+hF/kBJSIkSP8sTACdgvbADQImGixeBxHu4LU2IfZa9r9
	oGCNElJTcLSe+b+/3rQ74aoOOv7HlIiGNySeFKsCooA6ox1+z1K2nn4064PmakBvqwMCU3tBMB2
	Bw2s5HioUJ7W6N2v3U1cXglZ7ZbJ34EU8ppiMaIz+rFOqnhvjYgIEuhCdNLpDS/thcWDPY8TE1d
	/YJ1MXF8b+lmeRqQROj/2NcBSrkwGv6Btevvskz1CFaWGtxHbwBlWRfpoTDVwNBEtoKLXUWWYw1
	bHLBK3njxjZTmyACM+B4Sp6UOUA/0FOh+ifmCEyNGSaSq7CWU8TkvBPB1wUoqBKvHxedgiVxxIT
	lHBFLo18BZ0oJMEUgxXgxQ211tOftzcO6SGOjFZQCV6dTCZplFfG6IgttV2nnz+pbf5r9OedlWF
	tBs7DP4KFJR+zN3hM2slRbfBT6qMdw8/OL1NkBb4sKUMXIFEbkPVsYfMiTNhPnd/IxIlLKIRkyd
	cAmR8vac23M7QbEczygYBKZxASf21PKXy+8sKsRBzFi3gAC69DEtIz0mbRxa3bNd0zCGvtRlcxA
	QtRazPtGAcYEgjPgIymF9vBMtCTtE6jD3/8ro3gQVv7Atcl8IVgJwIDbBFobC7qGgV4gvJHH/2+
	340V5jbtRD
X-Received: by 2002:a05:693c:2281:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38b181eb94bmr4253876eec.1.1797968496213;
        Tue, 22 Dec 2026 11:41:36 -0800 (PST)
Received: from [10.61.97.38] ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm3822015eec.29.2026.12.22.11.41.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:41:35 -0800 (PST)
Message-ID: <71b76ad8-4d00-40d9-8bc7-b24fe99fbe15@kernel.dk>
Date: Tue, 22 Dec 2026 12:41:34 -0700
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
Subject: Re: [PATCH] eventfd: Preserve batched vectored writes
To: Ng Tian Xun <luckilystar08@gmail.com>, linux-fsdevel@vger.kernel.org
Cc: brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz,
 shuah@kernel.org, linux-kselftest@vger.kernel.org,
 Ng Tian Xun <tianxun.ng@bytedance.com>
References: <20261222033709.28786-1-luckilystar08@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261222033709.28786-1-luckilystar08@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 8:37 PM, Ng Tian Xun wrote:
> From: Ng Tian Xun <tianxun.ng@bytedance.com>
> 
> Before the write_iter conversion, writev() submitted each iovec
> separately to eventfd_write(). Two eight-byte entries therefore
> updated the counter twice. The iter callback instead requires eight
> bytes across the entire vector, rejecting previously valid batches
> before changing the counter. For example, entries of 2 and 3 now
> return -EINVAL instead of writing 16 bytes and leaving a counter of 5.
> 
> For larger userspace vectors, process complete eight-byte segments
> and return any progress if a later segment fails. Skip empty segments
> after a complete write, as the VFS fallback did. Keep support for a
> single eight-byte value split across segments and retain NOWAIT
> handling. Revert the iterator only for the value that was not written.
> 
> Add selftests for complete and partial batches and for a split value.
> The patched kernel passes both tests on x86-64 and arm64. The stock
> kernel fails the batch test, and the pre-conversion control fails
> the split test.

Looks good to me:

Reviewed-by: Jens Axboe <axboe@kernel.dk>

-- 
Jens Axboe

