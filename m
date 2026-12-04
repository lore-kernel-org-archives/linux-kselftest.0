Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423176;
	b=uzyrKl883vNCQQU4vAfmt217dkdDZvpE7DF8KmekhRkOe+cWuaJHNDLLEwwJWlaDzzFg
	 551XTdnOaIQT4Y7aQV8GwYQOXsw3QWeWlUasNmArLLl1vm2/gHGuWxy6cddDTdHNx0W1R
	 2AyzNpzX3LxJNv+w6XIa5JyroYHHw8QFgR/+WWOooJ+fM2dNEXYwl7QeGn3ta0oQBatui
	 qQMxMtQrsCHO4vdTzgiraf5f38smOdx2KlFoDixDi4dC4RrxUrnPzjmE2tJIIIC7Oksal
	 1HY7ybWudRI+NDA3atzqLqPnn1QhJ3+eNhQ9j7ph7W3z0msMUHdejp9CQ4sRcvmwsdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=C5IJh6Y73T7eaJNxS8vIJWQYlTN0ZkXJZQDgBwjp164=;
	b=Ovk9xPLw0zzUIjVg7lKamg9dIAIVpp09srTPGje/4oLAaAx8wNEluYlrGXWjCE6PDaC6
	 tvuLiqHzMHkd3yP43HBqJnZ3UNmpiduRQFK1bx6vd95DFvnHwZAzjcEpAYE1zYcFvecuc
	 WIkcbjJQ4XKcBXebG7csxXsvXBUPx8bVUlMT3vuGOwJ95SyEUby8Rk23opLplphO9nn25
	 9nHQOV01cZuUFsLje14h+BZosJFzyBKnilynZMesf5exgcsla/y3NIsOntRyZ8Vt+EO9+
	 HUM1QpIAaM21eNcxsXv0/JIpOejJu0AG3z0euV5uHsWyLMvsRUaFNWH/b0awv39A1TQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H6yB7lP2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F50606A32D
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 22:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F50606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H6yB7lP2
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so3873a12.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 14:26:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423174; cv=none;
        d=google.com; s=arc-20260327;
        b=Rh9W4zrqvEwuUfdegwB/i5SDmc6B/VGGiI6JWO8gEmgPbNIU5zk2RbhYCqq93rtf53
         sL0t+CzT3sMZ+C5FWtZpLQAuWgt7XlQ5ZYCRwJml2Y81uaHzNirPNsEgykQyIL23IB+y
         +cTeGVmxNUJXaNLX33LdHYbwtXQrrIG2q76uRaQIBQGa6/ZfFxZ+nTiy2jHgguJoALyq
         kVRkK/PaIDAoFx5sk+dp7/+t7zsda5+0ja0RSoeRYnZvQ8zTE8IPH9F0m3HiPg+M4i/e
         CvnSgjHWvPkWXj4A9mJcYg+yGwvzPVtFDyKuZfG0cas3+mk4qzIXIDbHVjNzTjrVkfWC
         xipg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=C5IJh6Y73T7eaJNxS8vIJWQYlTN0ZkXJZQDgBwjp164=;
        fh=kPSUaRzyHjJQIIUL6YBTVDf994b4NmGL2UDSIl5vyxw=;
        b=WGFZ/EBLbj2hdpoTNFeZUPOUmmKnvZfVPtuKDQ0zY0TXbVvIXOpBAThnj6rfSbCF9C
         eNWwY9noYFrAyeumv+5RMqTdb0FhtG04F8SKCIWxNyGOJGhhpuXYK0RHC6HhGV5gk9o6
         TkJCJpDVVG/zpIE35TdfBn3wE9RCip+JmCgLdDilI8o3wkQCj3uhLl6g1TUbmE83Lc7d
         1TkJV+oAo7bKik9D37kMSXaGrD95o1JKmrL9LNR56zNaZLMVmYBJ7m3HZkC1z1mtyLJG
         +jft2BKTApoiFCK32hIturqppfwl6cic9DtqVFjFSGTIXl55V8PNpk1I3Gfei2TClx2d
         1RVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796423174; x=1797027974; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C5IJh6Y73T7eaJNxS8vIJWQYlTN0ZkXJZQDgBwjp164=;
        b=H6yB7lP2Ls1PqijB95jKPLsqg7lo1G33c6CIEUDqQV7jga5qGrOUhgsmgF6eVFeg0j
         3Lg+/2+QeF0zZp4bAH8vO/OagOsB6ZXFCSGQNrZ6lI/5hImdJeZVmSjNo8WVzWZP36tB
         aBGMZRXtPA7mWHmJm50itR/wCiShT8bhL67ggYOkig/sYAnOc2hjc4DxI5BIQaRp2s8o
         llO5eQBLBFN861mA5clpL79pLiMQ28GZ0Qg9YhTa/lORP/Rkp2m3Mx2GYwh8ln3lKkms
         ZweLI51vciv8mREN39GWHnBkG2NovBX6MDZx0BhTKUOTm62zucjufCWsK19tjoTkltBx
         /adQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423174; x=1797027974;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C5IJh6Y73T7eaJNxS8vIJWQYlTN0ZkXJZQDgBwjp164=;
        b=bBREGk43yyawZ0cM6ugvD+uWCUVWdnX5ZLrXh5nVphumDr0uvAdTstCWwsiLMhbO5W
         xznYz7VXWrScHN13wE4jzl9Cs4E0RAIJkex6YAYwGkPiRcIkF5ITZAGoYYMPGisKMBe+
         Fml2lJ/aCC4dumzE7GTFwnxgTBbtW1esSk9yDgxBV/Nm9gRMmGIxOt3DRx4BrSXCK9ai
         aJw7ib5g7DQjZgYMRQ7OhrZE9+fWFvokOHENAdXLnc+QsHoXySTHj/eC+xz3ELO6eUQJ
         OOfqJjw/0u9qPkXB5EbKWFtSmYUgRPmZZT2+McdedQSRzyeTKI2xK6Ptg39AjuaEaoKg
         9XwA==
X-Forwarded-Encrypted: i=1; AL+hErG+LjdUHAxu9nn7RkjgQIviulL9NLVcKrQOYezxIyOuL/i1wl/pnqRAIMTVmr+EsqknRICsQH6kYakLS4I9qFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXo+2z3dCT1xlN86Cx92TdZ5PGBfdgVC1p2owGxu8mNEhonSrH
	lML6YGA6456X+ZRUZ/H8609y3aT01X1R4m/jA1Dd+XNnRLshJo5VtY2/wnsm3q5X+CbvhwLnMGC
	zzlMxoYHOiR8ksYQfxszhGS8xqQijPlEm52Wx02Ad
X-Gm-Gg: AZFdTZe5CSlskTlrtUUnbXTBqjJRiTq1yigyOJlJMU8UEiwzgPV6MbS13dM7aJzE1EI
	K8lWUmHEmpjrWF6P7ZbWc1JYuqWo6XR5wAqG2/xS2wENy1SFY2aY9dYC+Bc8gF7fv5/9cXKgU0M
	VJot8ZmCzS+bjFj8iSudqOz8Qv7E4lFwUsjGLCjuQnH6LNx/jAWUJUnbGSGTFnhuW4VZdkNfEo1
	9KXsIesJiRL4Z4UoKTCYzPQYTgEUrWRufV8Fzut3PzV1zQTRW/+CDo/ZBf2PvLznubvxUE+uVuV
	OaQfTwlNXgCBqXAM9tOI4/G21tGMr92v1GiiyO9inPl1L+GIIHBlJ8Q2XGuyEhTvjvTlX0559L2
	5Nzwqvv8V8bDFn561T+Rftr3tpSmU/J2ymxqUMg==
X-Received: by 2002:a05:6402:c506:10b0:6aa:128c:36ad with SMTP id
 4fb4d7f45d1cf-6bcd92d3adbmr8246a12.10.1796423173633; Fri, 04 Dec 2026
 14:26:13 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <961d3d81ff49e8dd5829a298c8d3a1a11a1e9bfc.1796329894.git.tavip@google.com>
 <CAHS8izM6YdE_MTnhE+hp4e97KQozi2sZ5q5zUSpgcPxzkyeR1w@mail.gmail.com>
In-Reply-To: <CAHS8izM6YdE_MTnhE+hp4e97KQozi2sZ5q5zUSpgcPxzkyeR1w@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 14:26:01 -0800
X-Gm-Features: Aa3M54oW9kFQ4NaFSDG4YXU6iYWU02UVyUEJ8Fkwm6TqqC330kSKcRayojLJ7HQ
Message-ID: <CAGWr4cQx8PZ=MJ42OMvTBVKQ+3YkrmW9+22eEX36OZ_gR0JzjQ@mail.gmail.com>
Subject: Re: [PATCH net 06/10] tcp: reject unreadable skbs on TCP-MD5 and TCP-AO
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Edward Cree <ecree.xilinx@gmail.com>, 
	bpf@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 4, 2026 at 10:46 AM Mina Almasry <almasrymina@google.com> wrote:
>
> This patch is too complicated for human review for me tbh. I would say
> drop it and post it by itself in its own patch (or even series, yikes
> this is complicated).

Fair point. I'll drop this patch (and its devmem.py selftest in
10/10) from v2 and revisit TCP-MD5/TCP-AO separately, addressing the
sk_stream_wait_memory() TOCTOU, SO_BINDTODEVICE, and
tcp_clone_payload() issues you flagged.
