Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148790;
	b=exejdAWwp+9uHV4xM0bmuq3kJQeIGJmJrSfXSDIlWULinobMDH1osZ94lpxPEsoPiq1i
	 rmPNKr8ma1UDiTwKtVtWUz1xxtdWm4jr17eE/aEyC1jGeyiQTHwUd951tR8MwjJx/6Ghp
	 HGQ9CBgbdlKnhkrrz+YgG5X9lvAcDVAHk3PPUeOrYC+DkFKi0kQYcVQxnc7li7qxmj2e9
	 BGUZYobPhe1WWlAASp05BoaqyMszqwhaByxM9TwCfdVCHnqmbmDhbaP3rDomCsAN63d/s
	 emyC9I+tTYDBS5R6x7aN2FTeqOqIV1GPhA1CrRO9GNrPPvjG3B5NgERPa+FWspHgZcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kyqKxxpi1NJ40/Es+zLhAbmXa4xjdnedT3x6L7azJ+k=;
	b=QBphqPhkPJds4zTyxrzXcaoEQbx0AztliS0iUk1dZ6OV0gjcA24NkrtxFiRLmiUfFYlH
	 CUbn4PwcXoN9JW80SbAHanILmBxzI01lY0jMXfg3kUotJjekRDo/gizUBXiQk80dl75sl
	 fZzgCKK+C9wcreYuQQV+lmscasVKwOq0+Tg53uEcm+PJQvQq4Cxg5LEHuh/94vlhwT2sz
	 OR1xuutvXPQrw+fYoET+C5mbDFqyEu3wChGp8l9MI8XGLpXnn8zy25wo6FZ3vTnQtfE4h
	 0A9bmzTrmH36S3h17cwTZ6EWe8uuprj70Z21VQnM8TOvBKkBa9AjE1tDipxD/WDAtMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lk2Go9Js;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05436606A31D
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 07:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05436606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lk2Go9Js
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38699cf08dfso3407697eec.1
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 23:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797148789; x=1797753589; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kyqKxxpi1NJ40/Es+zLhAbmXa4xjdnedT3x6L7azJ+k=;
        b=lk2Go9Jsas+cWhI2hbKuSVOhIFldz/lJsiXcEo4NqxGdINC6b7RbbtA1sJrQbQawtE
         dgaJS0zJmKY17l8V0xHVsVvXz5t58D+B3iRf+OCxDnFK878g3XMwxLgP0I7R4d8d2VHZ
         bgq3Nw8BPegeQ/DQ5DXWP73G1/LnyFLLi/CxSnWd0q8ZLIWgsDly+wzS5NGhq4zSij/h
         N7ZjRpIqJiiNprLDU87XykjBx6RplbTAszY3ghOndhN4BVTwQaRrKrK0Iquc/DeDFsAv
         5ZzNcbZyBpMsu9cKW6mVPR0YU7+5wWVRxPoQIaeTzTzHYgGAgCfhb2THgrXLoWF/m6u8
         D+Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148789; x=1797753589;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kyqKxxpi1NJ40/Es+zLhAbmXa4xjdnedT3x6L7azJ+k=;
        b=nMe3pOkLrP3OFjybTHuhkqE3PmUizJVy55Hm1Lkxl35hJjqqIuQHDPzhNxjyfXebtg
         Fy9OVMIeYOzgMEPc9d69U3ahpp9rtOPiXQbEZEVYCDRwu2MmuS8RqG0czDSg5bHZ59D6
         OV8iibh5eUAqbvSyWQuyBjmGZs0Xthl05Dll0KC46XLrZTNYfVquy1dW9buRpdByxu4i
         dJj48kKngRm1xVYsH16uStPdBMgH904Di6h2Cg065n8owpLk5CFLRXzd9XwIHamL6jV0
         qRg6c0sTOwRJ9AuBLiwGiFXz70XYrGmL+AbglUppg4m7OsoWyAoR8tfO1Xh8VpSwZc57
         Il5A==
X-Forwarded-Encrypted: i=1; AL+hErEVWEyJtIkd74vRiqLHs491Xl0Psb08aOrPLtqFBn8aweCIeyABNoguXCE2YjQfEirGqSicXk2Fy1jeCRDc1IM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPkd+Q0R7xeKRgC1oUAMjIG0GNKZFGiw2WxQ7tljR/RpjdDDQa
	dpNk8o+1gTcrGujz+m+0aVCCuGoG3oul2h8ETm6Gujz3jfmx9F2K55uH
X-Gm-Gg: AZFdTZdfjyVdTXsHjiNpoRKVcPKWF4pinkTmDIsIEtiHRJZhvh6IoqmOgtLyezlqJhc
	NKaAP1xFFPewAsuYaVuFyzUsC3mfVWK6MeqSbauvHXfNBTL5K6qY6kH2cO3rtCgsQ6ilomO6VFL
	rTSYOwJ+qbPeispYxd7ZB0da0WoaKEX1KiRHhcJUfdyERGTsR+SlX3ri0ZpQrHMngqkBt0e2tlV
	OgDAkJStpM+x6XCQLKpWZrrJUatNerlGAZrtIw5U9RdoIabLPhLMpxnEWfhAWm94K0B0SmUDLqc
	XvbBHCvCAjgMbHaULBN7zXK7NrkoAn0lsDYvTHxQWq+TmNQUPBhF0v+MASq+PdYUCUp/JZs+1IX
	wlC1cM1higtCeSzZMUwQlG58Ze76OXqb33EXGBnkkUbYtz4pr8LTfn+riCkts9fR7ZfH1h+baZQ
	LamjvEvPRdBKPV5LhgV6dPREAGPgaWhZqUNTDMenF/XHFON+Na2rbRPfOl4iz73JjvLkAAluBvv
	LqS7epmRokNyrWE5zsB9giAfKRbHpM0sm4hpGdyHiQnm7Mdig2QzAIsenZTw4fyy2F18/GIWNFh
	H2RQQ0/0PNPQyI4uZV/sP0zHDd+J/2mYeMRV9s3siQLms+DnyCc=
X-Received: by 2002:a05:7300:80d6:b0:386:a816:ca16 with SMTP id 5a478bee46e88-389fc93a7d3mr3792087eec.15.1797148789019;
        Sat, 12 Dec 2026 23:59:49 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:63::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm17239156eec.17.2026.12.12.23.59.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:59:48 -0800 (PST)
Date: Sat, 12 Dec 2026 23:59:47 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 2/2] selftests: net: big_tcp_tunnels: run sit
 with checksum offload off
Message-ID: <ax5Qc/87aDPtuhul@gmail.com>
References: <20261210074300.10401-1-yanhaishuang@cmss.chinamobile.com>
 <20261210074300.10401-3-yanhaishuang@cmss.chinamobile.com>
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
In-Reply-To: <20261210074300.10401-3-yanhaishuang@cmss.chinamobile.com>

On Wed, Dec 09, 2026 at 11:43:00PM -0800, Haishuang Yan wrote:
> sit was skipped with checksum offload off because it did not use
> gro_cells on receive, so no packet larger than the MTU was seen there.
> Now that it does, run it like the other tunnels.
> 
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
>  tools/testing/selftests/net/big_tcp_tunnels.sh | 5 -----
>  1 file changed, 5 deletions(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
