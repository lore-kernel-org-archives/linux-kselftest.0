Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534776;
	b=N9D7QPEbOZ+PwBX++5H/iT47EjAhhBqAaSzKu0iWO9DA4QPb8YwpNGdPcLsAUxKTAfIL
	 TPV8h+6c3JAxcfgrNwa4nWuyzOjZigsWZxIjp/vxCh8GBgiIYRqHP370pwXgEUd8T5Nq+
	 fuYY0rBEfKuNfwQSqrYF2Rl+7l5fEQ0rdhNqvDOQ5ZRLDTivbEVh3mgBbiXQ7oAUkoEtz
	 nc6KFPtKYw1Q6+PpV/X2ejzB96Y3xN1sFJ9ESHVpLi0V/Pc/pHCTUB7JgWV0AwxPa0NVU
	 WFPwU64eYuUI9eCtUOASAfFUeWqMbSp6QSWxAbelELMGPQ5sQuqqZv+K9YVjo8cWTDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vDp8YMuL/6zsqyqbqh8yyTGYdH6QA+FoQPTlJW8bip0=;
	b=ZiJrC/08/IUXqssAlUqQuin9IT0NieIrzhAZ6B8AaWJQtnv4o/yP9Z+o/5O1D4NhBt99
	 2PkFrQDx/xCKOdeFUU8Omn1i7wfjWbuHqh6WM95AxlgK6jmP2oDJvFBuJE1oeJYtsltoa
	 8bgVRwtpj/f0qrSPzJPST28TUGeG6vV5bSryhgSSN63XAdPcV8y4ihJu4EDFtLetGaj+3
	 g8RJ5SIIdTA2TJwneOeaedp6wW5MO5GnNuHEX1tHZXCtaxv/Es7VUOV38DmHm1QCtvFbv
	 DSEmsV0x1VFdYuMhtmQSMFUL7X2CafqSSCLypfWo6ic1KSCdKQVTTUUAcy8Lfp3LoRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqW7NeLH;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85163606A329
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 19:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85163606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqW7NeLH
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so1628307c88.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 11:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534776; x=1798139576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vDp8YMuL/6zsqyqbqh8yyTGYdH6QA+FoQPTlJW8bip0=;
        b=QqW7NeLHFHnwgIvbROXxrH3iSIAlrAtoDPukF+AfRVt7pNYGYOp/af6925mF5HEN9U
         ooEPWwCrkDxvxjCLKPFWdn/ST7iq9+t7sjC28cbvMpC8EHKIVQO/Ekh072MQsAUCTaJg
         292PM4JZpy/2R/7oEGccmvNhiwR+9rBFz3XNe/c+NRxfGwnzubquvYT+e6KSJ6BDBhW2
         iw/x9KH3GefFequUAwbZ6A0sAyJe0d7HgPbIYEuQDB//GJyigYOFyALW8Y6aZ/Ee4rVG
         KppWEI58Wrjwx2smJp64n8O+WT8ewPL/7NUF6twIZQbZsH1yypoCK+oxEjD0nSWBv+Wd
         csMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534776; x=1798139576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vDp8YMuL/6zsqyqbqh8yyTGYdH6QA+FoQPTlJW8bip0=;
        b=dxlNwL2dSWzDckgeKbOKHbAYoqgGMR+BNv06SXuo5L+J23AtRlnlyxAYoabJo5tcw+
         1FiUFTLbN4/oWNN9XTSYzm/LgCFkWwhqjnJt1Kw4aSdcsxM339mO7w38zSRZdwlXt0xa
         F/8bDqzcIpZvg970GaCO3QK5gvkaF76Iul3Ov3azPbe8qHugoCirmp0ruiBC+lONZaVw
         0wEq9B1DinxMB1iaCsQFCzeJrUmeMJZ40u6H0OX+N4lwhQOCDGzgFsP1zQVTCpnPbgiS
         d8m+klOSDisXUfzXrK5M3VKFJmhEywhPp0ZlUbQb9FJMmc+YBXORn85TXNkYFvQpB4pM
         RHyw==
X-Forwarded-Encrypted: i=1; AL+hErE+3bxjIAJgLar2nwQJrvyUcApXarY7dG/F1lv3qQ6jZD2zBCSZPIO1FgWqZQLfE1U314TbkBTPhOjuvTXQDGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4lhfdJJmNzjGjNbUPs4gzUcDqGTK65XHvL9E6omRcPrv+QaJo
	whZOb7ag+cCnCVDEN9uOHRD49u4UPmLx5oiXYruXfAyS+IZkyzoNokhB
X-Gm-Gg: AZFdTZcD0oT29TYAzuXfH55IclrMIZfK03514CSyeUieeuHdaYWAeEky/nP9vfp+pdW
	O1wcpFAk1HWRNGQay6FN1XGURxYRunFRGitvkne1zRy3gJfmuZB26xXLCHx5JtZqvozj5Dj0kEB
	RyckEDDxnKjnO0ai3nT6tcT3VfMu8TNdozs5nfoTkQXb+Q0xbZuBvEgbDtGpDYfT28tZkMi1B3P
	vgB7FbotV+PsBXhXF53lhoWPojKgGLIJLqX/1dDet9/8nXwiZWz+SJe8Wc/5fObgb0V1VpZl4cl
	S4vUpGJABcT8kXzpGo4ix9ftfsMtx/nqiKawnO+egfIbSaz4e3iGiIAW2KFUE0IuHenGGs6b8TO
	aLJgZfQRa6S5f7vPzNkGiPSL3vGGzAuxCvqvayIvcz33/ynQ4uMoQYe5ry9lNCDTQgpf8RT/cE0
	o0pU8ZROsrAuwcgiKVbdASLp7//wlu6tUmDF5AFJ/mLxQJi0or/AhZiZTxl32RQ/+iwwBgdehEo
	ZRGfcwaTb6Sjz8gBxMX8Ti0lbuOXJNQ36DzvVAJUxY6V5jd4zzbaiU7DIxvwHBrYNDwX1bM8n7F
	B15gpcFIrzw51iak13O0S6PDAA4QKrc1y/UwcG/HkOggfVt+7VLhQKqwQ+hSDzEj/L4wCIrpOoi
	AFgo/LCIQMQFkAYyKlNRBZp99yAxVdq8my1PQ2lPV4MA=
X-Received: by 2002:a05:701a:cb9c:10b0:191:a5b2:ef4a with SMTP id a92af1059eb24-1bc0c200d7emr2421855c88.28.1797534775403;
        Thu, 17 Dec 2026 11:12:55 -0800 (PST)
Received: from ?IPV6:2601:646:a101:439d:1083:41d5:7d94:8824? ([2601:646:a101:439d:1083:41d5:7d94:8824])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm19616040c88.1.2026.12.17.11.12.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:12:55 -0800 (PST)
Message-ID: <0e4fa3b5-34b2-4bcf-b872-8ca2c6a5dcc0@gmail.com>
Date: Thu, 17 Dec 2026 11:12:53 -0800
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
Subject: Re: [PATCH net-next v3 09/11] selftests: drv-net: tc_flower_police:
 Test policing across reconfiguration
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215234136.574254-10-mohsin.bashr@gmail.com>
 <179751861251.3147.4921095422360279164@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179751861251.3147.4921095422360279164@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


> [Severity: Medium]
> Will this ksft_eq() give a false failure on drivers that round the
> requested ring size up to a descriptor multiple?
> 
> The cur // 2 fallback ignores any step the hardware needs. Some drivers
> accept a request that isn't aligned, round it up, and return success, so
> the KsftXfailEx path above never runs. For example:
> 
> drivers/net/ethernet/intel/i40e/i40e_ethtool.c:i40e_set_ringparam() {
>      ...
> 	new_rx_count = ALIGN(ring->rx_pending, I40E_REQ_DESCRIPTOR_MULTIPLE);
>      ...
> }
> 
> drivers/net/ethernet/intel/ice/ice_ethtool.c:ice_set_ringparam() {
>      ...
> 	new_rx_cnt = ALIGN(ring->rx_pending, ICE_REQ_DESC_MULTIPLE);
> 	if (new_rx_cnt != ring->rx_pending)
> 		netdev_info(netdev, "Requested Rx descriptor count rounded up to %d\n",
>      ...
> }
> 
> Both multiples are 32.
> 
> Take an XL710 or E810 port with the RX ring set to the maximum of 8160.
> Doubling would go over rx-max, so the test asks for 4080. The driver
> programs 4096 and returns 0. rings_get() then reports 4096, and
> ksft_eq(4096, 4080) fails before any policing traffic is sent. E830 does
> the same thing: its max is 8096, the test asks for 4048, and the driver
> programs 4064.
> 
> In general, any ring size above rx-max / 2 that is an odd multiple of 32
> hits this. The result is a FAIL unrelated to police offload, and the check
> that the policer survives the resize never runs.
> 
> Could the test compare against the size the device reports after the set,
> or pick a new size that is still aligned?
> 
>> +    got = _iperf3(cfg, dst, OFFERED_MBIT)
>> +    _check_rate(got, RATE_MBIT, "after ring resize")
> 
> [ ... ]
> 

As replied on v1, this follows ring_reconfig.py, which also checks the 
exact ring size it set.

Furthermore, the halving path is only taken when the ring is already 
above half of rx-max. For i40e and ice, the default sizes are powers of 
two, so doubling them stays aligned.
