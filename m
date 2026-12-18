Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595720;
	b=oo1ibEjltmJmyfDoK294WNVsNA+B6J88ai7dz//LEUBThUo9P9o3KlGDDUDObBi5B5ZS
	 oFZyFJTXga/RjMAlFZ+USdqVvRf9avhqfga4LYveQA84OymREXYP2FVFN7r2IzrS1jiwS
	 WMmiYqzCVWZIj4HnH6/r9MN9kJWBC2OVtJWFpusfJVHb/ryhKhNzr6Gncyo2bTVkx3wIi
	 6NCUB5CEpI2qjF5VQnaFD51I0Z699yxfMREtfPBGv9flikSr+w08n5bMUqZltZH+HEuNn
	 fbp2SsDKjKgxGvVfj47qUkUkWeCTzjj9YtPixI5JSCpEz4BW5KuxBs+8HWyoB0a6E5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zi3SImSPrApNJjUph+iIQpph3ButR8KyYRjtd7Bp1PE=;
	b=omGSuFYNGUfhxxOqbB4kcz+br/fNxpYsHhBVlMgzwyQgA24gVmYMXWTdxo6b6qz7ufjM
	 eOyEIHhMZFvQ63Ub4TeKO9ZPfb6jNaEe7LpaRp7NxeY2AurU1q0mMUEU03ijrFVmgZUT1
	 6Cqnnc5tBu/k0qZYYcCYAVz1SumU5Fibelw/SFf+eeHpui8kSsMvr5bY59X7D/wD7tVMS
	 kgR8p4/FN2LTxzxIO3vVXRsIPMj37X9X/4i2BfyS2L3d6vJmdRw363TMlsRu2wVMH/stP
	 qDQsdEheZKbJFJ+JHuI6ZErTFTQWWuh7HtolPe5b1OQMZYMaREid9GyB7SB3nrfEnzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=p2ETvxzV;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533C1606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 12:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 533C1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=p2ETvxzV
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso3193749eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 04:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797595718; x=1798200518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zi3SImSPrApNJjUph+iIQpph3ButR8KyYRjtd7Bp1PE=;
        b=p2ETvxzV+UO4eCHlAD3KSgex6dVMxTloOTxOcryT2l8w7VNvUL9tHYqt1Y78yTMGli
         moXsgYPpIrcsydmfcqjGZA5n2pE2F3Wdyf6bd2mD+K1Kqlepsyo4DuinI+7Kb9yMhjXw
         Q2ezkVCFiaxUeOvIbsAh8B8xN8rXzsPBKCWcbPCBP3pm3KDIu6OBwJ35BWNs6FXSipNC
         Xb1aeUCGQLCj78HPgX6Z9cTlp5xkuyGFKhGjZC/6kaIFa8BnMRHUyM235c/yDJg4/hIQ
         t2wUm8V5fGYxkMC9pLJXSTbQzDjubTxIioGg21EZE33yw+6gwSfDDKbvNjGhdE0afeKa
         KyQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595718; x=1798200518;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zi3SImSPrApNJjUph+iIQpph3ButR8KyYRjtd7Bp1PE=;
        b=LtjOgHpQW5TzWeGKWGs1FOv3QGc4rtBoiqqZDCPrkLNRwaBDnA0wGxJ0sz2M2YPvqE
         Ct0/B3//XT47WY4p1qxGazNSbjrc7fVO3IjB/lSUvG81n+NVh19LyiPtI4BQJ9KgDaRW
         HFSaksufej+T5/oS4BVoGkiY8ghWUSbyRwkcBbKVCuVObYRTuLXf/kLTI/ufiMMGJW2C
         U5wlOD55Wj2/oc9/nQpPifaI/cXIwBWdOruA/3Ncmu6NUfrp9JQyqzBaEJ/C1XLYeqER
         7Xb7aBGSS4Yp6YyBolL/AJH4ok/KsQV/23rjodBXA1NKqRldc8IHQk6jK0+17CEPxKe3
         eguA==
X-Forwarded-Encrypted: i=1; AL+hErEdePLsLugHGdw6MD6F/RJoY0YtW1rUqfEbTRZ5m21Pe36BjTrwPzQB5BSkhgJ+aHXE1wNagX+4ldUR52/OtQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuuwcsBKUCd1VoDDNjhFEMZb6WRD9LI6TNZbbFJrHjRkAgQBLi
	bodDeobHTqgsmXEOer6Lp4wUt7Qum/Jf51xdCVt5GLiAmqPxvcorNkUGjTYpgmuUiMU=
X-Gm-Gg: AZFdTZcuNVNTgoseDKJXKAZmaXM8k/bVItikPSxW1bP+6s8VVbwfK4Mn+CYHcfPc+3n
	zp/D6ZxWzd3VEPV6bGpbor3X0bl4EID/4+xCJu/o7o/zy/8+SSG/WmsKO/XRgwj3J2rRycm9xHp
	aSq9uAk5A5WA4OxVbBfLXHcyeMDHGOvf8U6PJPIoz166WVEtH+PErBnZCvR5NWYgYPCq755p48D
	eAVyfCIHqtjgdBHL0MlDcUCX3PfyB7XQE4eWl9HLHwqiUdagowzyLl0VSpaFe8j5EkJgdRgAQj6
	9scn0g/CAaIj8s5bAW6eQNFLCb14dLzKRsyzw76NTgBmldQm9adMWGEFz1xZo69HZga/bq4poGG
	PNuRJtZUHLAycwPPrby1vxK43evwfD1l5tnarseQyPVxJd/hcz3o5iwj7o9UFTMyNbmdsjGREdi
	3Ewy7YAsxu9dMnL/1Uk5tlmldfKNdICXIfxvt0+7otLz+gcLmNaCYJnLfEl+fgQm5F3pdNjXgeN
	gKivIxem+Gw8uUXx2bQ75C9q7UFXO3LtuXxsE3s2iDUQVdbu+TA4tZA0CQCU1g3tq6y9Rlje3o8
	LOEz24eRcsvLuIiMN8X538GVENc58JxKO5adPeaR/B2wbVLO/kS0P+e7+ubGoi//nGbNt96KlzM
	kpCScy5b+N1e+UGQ9qX3WySxQGZkLDJD1zE/U03q+pkam7IzUwN0s3GgnfchDFKGaD2hX5ivpq/
	Wvy3qDTfvdZChkCvE=
X-Received: by 2002:a05:7300:7306:b0:383:71a:2b14 with SMTP id 5a478bee46e88-38a84d4024fmr2683614eec.10.1797595718347;
        Fri, 18 Dec 2026 04:08:38 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bc19604856sm11598405c88.15.2026.12.18.04.08.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:08:37 -0800 (PST)
Message-ID: <2f8f99ee-18d8-45d1-8dc7-bdc65e31f779@kernel.dk>
Date: Fri, 18 Dec 2026 05:08:37 -0700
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
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for
 Nested Activity
To: Christian Brauner <brauner@kernel.org>
Cc: Mateusz Guzik <mjguzik@gmail.com>,
 Bradley Morgan <bradley.morgan@linux.dev>, linux-api@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 oleg@redhat.com
References: <20261211192621.1056520-1-bradley.morgan@linux.dev>
 <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk>
 <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
 <20261215-eiern-banken-stark-433308821f35@brauner>
 <g7juigdr42bkw26hlrybt3lu5tnz5zi2v4os2gv6epg3wqxhsv@pk3o6go2ziyf>
 <fdb86316-28a0-4be9-a92f-20b75eaad1d1@kernel.dk>
 <ead78f46-f868-4d1c-8f07-ec8060c3e400@kernel.dk>
 <20261218-zunahm-golfclub-plauschen-a44f939a5e30@brauner>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218-zunahm-golfclub-plauschen-a44f939a5e30@brauner>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 4:15 AM, Christian Brauner wrote:
>> This series has two parts. The first part removes tasklist_lock from
>> the wait path. The second part lets io_uring reap many children at a
>> time.
> 
> The whole prep-work around ptrace, exec, signal, exit, and pid should
> please go out separately. I'd take that for v7.6 only.

Certainly, it's really 3 separate patchsets in there, just stashed
in a single branch for testing purposes.

-- 
Jens Axboe

