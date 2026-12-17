Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533658;
	b=NFjWC5wjoG63tzef1iiGUXb64huLVcjqpPKWbnCkaePP3AlW3d6tpkZvgoZ9EXaY2JSF
	 prm5CKzxh5W2sh2yYZyFPYVakYmVXor2c/nniGO1CvqeqpsidgZhKy3UVIjfEffIYTmZX
	 4c5NliJSLWbSl1byaqdeXduA/CfMezoYXXtBQohY60cMV+UveloyDC4/bd3jHP9Vfbwya
	 VtLXW9wKRUbTxDyf2iaa0fspBoRG8HH+Nkax1lhT8dOXPiJ2hQ/dbekc8B+q36qiJV0Ds
	 T++cSGOF0CXlu9sCDlb/UypcoNwWVPIUg9P8MlyxWOipl9VLk+Q7jpUV2PvZisczGNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=p9Cc5vlBLyPGbGaAGt0Rfhg3dtfmaYTu73KjFrekvXE=;
	b=IEr6vyYMTurMC/YnvbDkAAiL3YoU6HUJKTeQWWEOykyMP3qjvGySJFqvGpQPGsUABjcg
	 Hw09iAnupPAG6ad+5ASYCQmhe0MQmW6E36XGw1ylJnEcMfFGquh3ePS1itO3gtnb9QAPE
	 dHT5KpenqY4WooXjxN1ZeF7QYcwBAI2/i6O1JPrd81g7NMFApuv5UjHnoSNLWAtXrSk8L
	 3cchbMp/wrP6r6Wmsiv3U4GlBUSJAAgkDKY047WMsWVVfetpRq8SPpUE2Te+PL6MFb2a5
	 ZQz7Q6wj+ftDdA63VQZsopQn07h/wuB9iNtdYQpa3HaNaSK8VMSC+4Z1H4CXDhnoBWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vlqes8bj;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F55606B79C
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 18:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F55606B79C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vlqes8bj
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so1298326eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 10:54:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533657; x=1798138457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p9Cc5vlBLyPGbGaAGt0Rfhg3dtfmaYTu73KjFrekvXE=;
        b=Vlqes8bjv+KglgVGMTpcvVZ1mBHe+1aJyRuXN0D6t3LoJvn7Ys0tnCAn9YnKGX78Je
         C4Bd5swRvxujXjcr9XeRAM8IwsE71G9Gee34cz6nb1la++ycKGR9djjpkX8gZEaqW+c9
         IP9EF6jL5qRZyZ4xQJ9APOqs9JCJiPztFAdQ5YenZkJkCf4eIM0Wpr9xmtT7ZJ5wgQwm
         knj1bN2nqa10frvf4IbE5iWvVhEXJaLSVpF4aQY4DxSzm0xoeI3J7fyBtqfKVse8DbSV
         ra1Vhp25JobCTDJ/ScJxZ4cmpEUXL11qUxo9RGL4FE4zJ7TeIJV6wfYWhZhTVYo6zO9p
         Hd7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533657; x=1798138457;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p9Cc5vlBLyPGbGaAGt0Rfhg3dtfmaYTu73KjFrekvXE=;
        b=nwNwdrhWDfuehUvhvR8nrYYmWUwFX6dehdWtpYK8nJo7FP+96+1K5qQ6vBzvvKtM3m
         eLlMVsUSuTwK2hH0DCRS+Z3Cb1YM7KtgpVAbCbb5FsgpqNum5wXbuXq6kWlrHYnZRv4T
         btl7jRa51g86wKHYu+nWVUX4DehnQI0t3Xtn8au9X0sdMBdHgtqjEPVj9zeVe6MyTegj
         e8jnu01bpgn877t7zSAODyVmFKLFZlFuZIbKXPexM6e4+TNXu7TAwTjSZmcjGZ4ddx/n
         6z5q+j124VUye/vIB4QGHqml4D7OPIZ2YReOE+13wTq9btK0uZkfSaY2YDPfPgj0TJC4
         NCjw==
X-Forwarded-Encrypted: i=1; AL+hErG1eczZ6hG00tx/RSZbk+uTBTmE1uDa/JfkZSamTebAre6byMG7CVlx/huCDRSgqNNO13LNP4pYDIJLS6g64PA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJItNmhQxFTyIe8c1tFGhrziRSDEpOkGQ/xrsa0GaJaNNzKP7r
	kIlRgyRdjTC0R+noNWyS8G5TQNW39mEXHVgXV0P25OjXOOidYeUvdkKI
X-Gm-Gg: AZFdTZf823DJuOQ27L9ZDAZUk874louwENzM9gxI30no/CdEBFVEHKE7QOzBxi1BShK
	a/f0X14fSRdmuSIemsUq2kBujrLkhepfqIxGrw/30wcK2PtcBXkERezwq6jyzEqfJFawOuUOQMu
	v/vZvLalYx6PQtSr0zk0aM6WxT9q7sqLVGYUQsUlF40JnzWjirc/kziMchkGemDfDyfbQRwG3cI
	+UNgHzfQ+jnQY5r99eXCnaLM7/IP2o4gJ9lDBOy5cCWbLpq2PT2mgD5I0eIoZs3M387s0hSghSf
	+XQ1sSmG3hP7/9JO8Rv0TSY5hrbO0+gzg33EsuCzG43SkIkfGlulMmlBmhVmykBDd9uLPuxHLfg
	IPnJQOLjCrqRWtTzFXYkojjncJGaJb6z1siwXpGadPGbJpzERX+A4REWjukM1kN7GXQqm+dQIln
	8zseYpjjug6KGnNotr0FDXe3pPXhb4CGvcmw0/Pg28yCpChwlYT40/5nGndFdnPtZxipCJcjh4i
	XMHLIQIcmqXffJSbTQRyJJOr3gEO6qJRpkHWztsW8i5RgCmI2ceGEPcuLMwGTu66KZOtVobuOCH
	XSy6v6GJyFtgB9Y2IzxbS+ApAqf5zj0vm5UpyLleHQ12oKDDqfc56UDxJLkSgOpbp9MqUz1atbF
	d3vrI7gbSRkC87hRb6iV0EFs735ZB3eZAxvWmsafI5h0Cy2fq9n0bBbgPvAuZS+SG
X-Received: by 2002:a05:7300:80d2:b0:36f:202c:48 with SMTP id 5a478bee46e88-38a725d1881mr3424802eec.14.1797533657291;
        Thu, 17 Dec 2026 10:54:17 -0800 (PST)
Received: from ?IPV6:2601:646:a101:439d:1083:41d5:7d94:8824? ([2601:646:a101:439d:1083:41d5:7d94:8824])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm21246165eec.7.2026.12.17.10.54.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:54:16 -0800 (PST)
Message-ID: <bb5650e4-015f-47e5-b314-3ec783b3e1cb@gmail.com>
Date: Thu, 17 Dec 2026 10:54:16 -0800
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
Subject: Re: [PATCH net-next v3 04/11] selftests: drv-net: tc_flower_police:
 Test the policed rate and its scope
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 juanlu@fastmail.com, bobbyeshleman@meta.com, dw@davidwei.uk,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215234136.574254-5-mohsin.bashr@gmail.com>
 <179751860853.3147.3273120040919427816@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179751860853.3147.3273120040919427816@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

>> +def _dst_ip_rule(cfg):
>> +    dst = _add_secondary_addr(cfg)
>> +    return f"protocol ipv6 flower dst_ip {dst}", dst
>> +
>> +
>>   def offload_flags(cfg):
>>       """
>>       Check that a skip_sw police rule is offloaded and reported in_hw, and
> 
> [Severity: Low]
> If the iperf3 server has not exited within 5 seconds,
> server.process() raises subprocess.TimeoutExpired out of this finally
> block. Looking at cmd._process_terminate() in lib/py/utils.py, when
> communicate() times out the child is neither killed nor reaped, and
> proc.stdout and proc.stderr are never closed.
> 
> Nothing registers a defer() for the server either. The iperf3 -s -1
> process can therefore outlive the test case. Since ksft_run() catches
> the exception and moves on, police_rate and police_isolation would run
> with a stray server and its pipes still around. The server could also
> still be bound to an address that the deferred cleanup has already
> removed.
> 
> On the error path, where done is False, the TimeoutExpired from the
> finally block also replaces the KsftFailEx raised for the client
> failure. The iperf3 client error then only shows up as implicit
> exception context instead of being the reported failure.
> 
> Could you catch TimeoutExpired here and kill and reap the server,
> similar to what kperf.py does? Or do you think this is better handled
> generically in cmd.process(), so that other background users get the
> same cleanup?
> 

The server runs with -1, so technically, it should only timeout if 
iperf3 itself hangs. I believe this should be a separate fix in 
cmd.process() instead of a test specific handling.

