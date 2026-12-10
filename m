Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796864359;
	b=41vnjC+VPuZPdu5bcmT+WVRSb55+qhN1tDDzYub152KMZ/oGd8Ib9/+cFeHheQTi0Er9
	 klX8Q4kyiruOBV/mT9PdtBZQogbBw5xI05lIeLQRA9wZiJvAPWEOqc4AzpH/qyrf9r3X1
	 YmVm7LdjC0jVbW4/HtNh5NPXXGbNmnTB2scj2x5M8Iu7fEcqO4bXwsssvMGjo42gclBuD
	 Y5RIwK3cwLHkKUzJ943D1hs+k/ikKIrP2FM4y3ADsAgfgqgJy6yoZ4YTJVcCBs+w2a3Gd
	 r0B9VieccDKl6bho4/kg+4aeyeOrsWj1bLdXjOztwNg8q6aRdW2Fcg7TURZiiWsOjvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RT85swz5hIlecGBMheN68e6W7jFdorAkC4Vw/7hLu04=;
	b=WriN9IP80SRUUOErJ/UnA6fMlOlRPCiaDRdIqpvIe0zrNoxyUpYpuMl2KNd+IhRMp4qa
	 DsuMRp+Rye6BLHVtjDqXHmbAPmiv+J2yMRecT5kGv9vDrt1C75D0N0FbxU5h/dxjJ/K7Y
	 b3QKqGuTpXzBtj47XlEcoU62LHyZ6TBbnfdyQB2OtatHkVmeZvpoKrLo1xPbliUq+lUJa
	 aFr2E+fnqGS6avBmmHJvOmVSPyIqfoqr6ahraXhBIz0+kTmaVF47b6LEnhvaRqVzRYKdQ
	 MHJ4tNnRtvyBDN5CEyC2B9IMrWJLGM6S5Y3A390Fbzlavl8xcK2yyaDl2NVEQALUyQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pvFQKAE3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C93606A325
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 00:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C93606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pvFQKAE3
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-54492d8a988so112181cf.0
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 16:59:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796864358; cv=none;
        d=google.com; s=arc-20260327;
        b=BuI3QL3YCgS2HSo31MLoz8JUrFrAjQfSCDoHnmJOB6CjfW/w//5ZqkBhIrgknlXOY2
         1rd39QviSorFQrCcioRH+C+4oj1VZXk/d8WY6hChPum+Hp9K0hn8+aTYwndrN0Qht9wa
         ACnkam1/cffAM5rDXVbQR8F7ypsgXHRfQy6Y1kLrFGlzrdxjlELdrmOsZIQ/4T1E22l0
         lS39U46CNra7oEQxgiPmmtBtYtSYZEUBYZYFhASYdHAsw5PnBR46kK22TChuQDLciQxQ
         HKLnQvioTEdaM6Kl9Sqcbr9w33CYLv/UjM+UtDsm/MoXE4R/zEoEXboSQnhpWg5LxNlf
         8E5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RT85swz5hIlecGBMheN68e6W7jFdorAkC4Vw/7hLu04=;
        fh=U2YA9KtT5sL2YAfReq0Swbz22sG7shpr+LQPwmZUlvc=;
        b=EL5Zpwl+9ww8+aArLLJxrfWEjbgixLzzM5gCVN4E5yUYlBnDdiA+h94j/jhNpeg4BY
         xoGbQnr1S2ce2SVv4XQlo34F7TmvPQjK/DLceuXAeS+LpAmxBz3nl+ha0zhYbBn0AJwH
         OsgXoLDJrfn5nmRIUrJJddTXvi1QlpTl0aaGfrezGG7QfSU1xxtco4QxB8yCu3aTLJSG
         PLUfgtmTdiiMGBaoWY+NWiSkp9tz2J/EFfQUb53uD4tZSb0pgFTvYpNHYkFPqz0Td9so
         GAucgXRXk1vPee3yawOx+vmdlOaNibwnVjiNrsMtmDh3/1LyCadqkn7Aj+VWRmm3QOPx
         GalA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796864358; x=1797469158; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RT85swz5hIlecGBMheN68e6W7jFdorAkC4Vw/7hLu04=;
        b=pvFQKAE3k4M5gn8vAzRVBR10oOcMDk8q2Sfrx4mVOCTk8GxN6VfH4fAEJYPmHV803g
         xgGHWT682wuFNmTC5YAiY4nr3fKZZuhyyjVDZ++a3TkxpcXNls1CHLkFUEhQPGN2tAXe
         jjIIZMU19wlZ1eHUvUeEpdZTGpKtDfhuzya4jL6tCvTpPYAOyDT8X49xY/asplHh/MWB
         UzwrEG8vy/EboZg2omRFP2iAMzJAojYB5G4OLRk3ZOQv19HASLLdvSbcS9KLuBAiwdDK
         dTww/qtalAAN6XQb7J4G3wzx5hPr6fiOD6oREn3tBw4uZO/4jUlEzqFZ9EyHXkJbQXbg
         dejQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864358; x=1797469158;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RT85swz5hIlecGBMheN68e6W7jFdorAkC4Vw/7hLu04=;
        b=Pc4CQySXrJzj8a7bh+yBeKJzB8xEWH4/rbcI/+eOcVSd5hu197yqsirtWhsiSpANzR
         WRDsdhiJZ51lQmzXfHY81Z4C5/RxQ0l8fCFWzjEbIuZY6RevhJLZOu4L4yGGqCOAN02W
         /wMzwM9X0uYyto06Y2sdOG7prKr2Df9o+90RZ3Sdy6ntNTo/kJzBUBdI1Eb9SR8WprIl
         12LbHXVfcBelI5XOFjXfRUDhK7Dn4VL8BuogCjeWHIzj6jBXjEqzZgEyvqZnccjEtMqw
         6Dvv+15U2Cndx0RlSzPl/YF2SlYZLN59QdmxvE+5acw8WCYRUZPdBCB472zbHbF6lULQ
         +WQA==
X-Forwarded-Encrypted: i=1; AL+hErHFcjPuSxQrnX8t9ULO6ONxteAtTGgMdHuW90254k3WI7l/0o6K1zpa7fHmIOSixr6sKbhT2xMmbjHaU+4gEa0=@vger.kernel.org
X-Gm-Message-State: APuU4Z87KrKNjyUXijtSih+82hQ0qC55rN60NE2bLNCYXWHUSKgd9JtQ
	xslVUMzDQNEjhMdJCxHxjT7FpNsijktTelQKYbUqZ16HrXvQJlTWnohdzhgVB+dUtR9+UfbdgUU
	3kezAlV3jQIpMT3J7ZTSGsts1yHIvIZvryqxDNO8q
X-Gm-Gg: AZFdTZe9mnYxbSh4BSB4jLG4QrOcGxzSCTT+Z8uXUsfT2RtKTADFHl58e9wTtTpSvf0
	y0wIenJJIdv5/9NsS4fiAPCPzvoV60WHd5Cx1Kk4eu+TU1XaY2QqJQ/lKRpz90LhvHRlB738ANF
	sNeIxOpW631CGFJYGByPuLam8lS0Dp173yrfVgu17hO/pWISq5HZ/CqFNgiVB1caQtAXD+PIXYq
	wN9NgtWh5V13YxpVeYGbDOovFD7VRanH9UIUL4T+ejWNEkEA/lfmtZXeGYvDEGbtVdXL20mpV/i
	MUiCnehpsQqXUgUe8iCEs0Fs3BV/A/hGyt+YUrvbmFmW+Iy3bmND0jflkb20pQ0EHpTcrkzMbRG
	Dj9o3HMkUSz3XjKWyMBEf3CdjyBqMIyxhabDpbpgENvgMSi5xoodf1w7buGMhncSpsqqjLLoQ4T
	HQm6L8qQRkFGTsZ+IGMJXgO7P8CLm/AGiIMywuA/yoLbJ8fe5MnMjN1huX0v6TADtOPA==
X-Received: by 2002:ac8:690f:0:b0:55e:7635:6abc with SMTP id
 d75a77b69052e-55e8c17f32amr3062391cf.26.1796864357389; Wed, 09 Dec 2026
 16:59:17 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209072757.564319-1-yuyanghuang@google.com>
 <20261209072757.564319-2-yuyanghuang@google.com> <20261209172553.GA1798420@shredder>
In-Reply-To: <20261209172553.GA1798420@shredder>
From: Yuyang Huang <yuyanghuang@google.com>
Date: Thu, 10 Dec 2026 09:58:41 +0900
X-Gm-Features: Aa3M54q3QEify4oRTxq9fd5_ns6bMCFXD10Z9PAALNsRIIcIrVTDUiFH8hrmlSU
Message-ID: <CADXeF1GJ4RGR9LNvPyZ7G+eW183NMjqv0JuTEPfbfcGR7Z6gLA@mail.gmail.com>
Subject: Re: [PATCH net-next 1/2] net: do not skip addresses when the dumped
 device is gone
To: Ido Schimmel <idosch@nvidia.com>
Cc: "David S. Miller" <davem@davemloft.net>, David Ahern <dsahern@kernel.org>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Shuah Khan <shuah@kernel.org>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 07:25:53PM +0200, Ido Schimmel wrote:
> Technically this is a regression so it can be merged with Fixes tags
> (don't respin). Previously there were cases where the ip_idx was
> correctly reset.
>
> Fixes: cdb2f80f1c10 ("inet: use xa_array iterator to implement inet_dump_ifaddr()")
> Fixes: 9cc4cc329d30 ("ipv6: use xa_array iterator to implement inet6_dump_addr()")
> Reviewed-by: Ido Schimmel <idosch@nvidia.com>

Acked.

> BTW, this pattern exists in other multi-index dumps, are you going to
> handle those as well?

After a quick search of the codebase, many similar issues indeed exist.
I will try to reproduce each one and then send fixes.

I plan to target net-next like this series, since these do not look
like critical fixes that need to go to net. Let me know if you prefer
net.

Thanks,

Yuyang
