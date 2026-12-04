Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410151;
	b=mYdH5LTwWbdPgVoolGlYaIWtdc3/F9+CG3RpLhjvCxu/cz9188FraGxHy3ya886hCzJm
	 F4mYUFE1eUhLitl3eLcpRYmUcA4bZH+5OD+3EbVvoG90Rg9HmMtxLiMq0L/DLsyJ1lcj5
	 lLxmvKtgDOyQHiqO4/pYuFMLVB3zElZ4NZql2BtB9kJRU/Gdzkaji1qlMw4QPHN/2N7W9
	 MRbopxuVBX2lMnUg+NfUHkMhItHKsLoCeYrCesivDG/S4QVWpZnWNpjAXFeunMLv37k3a
	 XZNTDSY+lHX/43Y+VGJPqgd03D/UiIrzAfLJ/Yy71jI4+UXc4bBEq/Ax7O1FkcoA9EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HHWuxUys639vCqmkoZvTNoRCWrtSeax5DMTkVx+kyZQ=;
	b=I7xO0zF8nAlJ8j1ejlRMYefFecTLZ4/y8uHugGrDNjE95blOR1Ay2M5E2fViswVOcyJs
	 wOU+hSnmUDfc/jJPfaQhM+W/jyfu1s72zFv3k00Ascq+iYVIhw4adOksPQxLzS/zU+A3a
	 NgJWIrFpMeNh0N4pETDnade6qJfo4ysBSN38rpQ3eYuTzyM8YJtRhY/hG8QmzGlKUKFkO
	 5l/KFajX/0RYhtfQR5LerTb6kNy1XEzKxsasZFM5iwm5t7ttDl9bDX7cHMVNdJ1aU/GFR
	 9dlCkfIttVe+fqc2eOXduROycgeS31UHnjbTSg6pk8TsgllkpvIJRT6SMoT5q+VRnSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ICmWZ3t7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D6D606A69B
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 18:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D6D606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ICmWZ3t7
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so878a12.1
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 10:49:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796410149; cv=none;
        d=google.com; s=arc-20260327;
        b=RG796L4LPtPlZPLh9MWlmHXSkz2FtTmVlE4RdSZd2jZeADUAbOrt3Yw/6upcekAnbG
         yYKp3epAd2S7vvy3MjvyEouh4HsBQj2uXDv8taA7S68gp35Tm9vTHuvMBpk6fGOHhtuG
         TJ1JL1LNc+KTCUmX3/Y3yamoy+HZyZCU4FYJxSQrvYYwDSmne8U7u7+7MIoOysUvgi1d
         8B1U59YN2btuQ+4ASgXw1FaDE0Rha1dwDyV5v1VWNh+LWp9G4zLquAUmD6cqT6/Tk5+Y
         qmzkeB8AiCMo8+vOjhR7jCJ8Bn8IRHhEL3MMmYCE2lzU5Gpv/2elubwd9jX9xAmNHa5f
         0oCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HHWuxUys639vCqmkoZvTNoRCWrtSeax5DMTkVx+kyZQ=;
        fh=2MRnlT5V5C/Wy5TS6ZgriKEeUViriQVvJmXDpbV+GUE=;
        b=Bh38zhb7H/l6D0/e2tBhjzOnEjd6BGetGT5BKlt6yAfRYltNjttvP8iq4TlLCpz0Br
         659w1n4k0Vm7gmGR+ol0eIp+FiS7dXvGZXxIlYGc7Mz9JKJ8g71KdsiX0xRxeRjDX8Lx
         G2+mRc1qZM+T00aM5BOy48pcCLswAwc2QcPg6bLXdXau++Fqg0APQs0HflVlzLT2gE98
         DGXxA2uC8L4Wb6MKVxVQJT1+MAE/TquZpQIbQ1kh9MydA6b/L3a9tmewIUO7YDdUqI5P
         GKh2vFdV7WjzbWNlbATJWJKXzVS86D/E8mr+Aw+PifJ/Pr9Rm5UljwkEM/RZx2rQls3N
         eKQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796410149; x=1797014949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HHWuxUys639vCqmkoZvTNoRCWrtSeax5DMTkVx+kyZQ=;
        b=ICmWZ3t7jLibf6OZE5lt3Cti1uyJsvd7GRJ1yRLt2t1+URB5BuO8T4+bkAG4RaCmWI
         ehQ27utAwioAo4Jy7X00goeKkWFMJvsM9MQQdtyYhgR6ToCt5JdCp573OiineN8XOgF3
         jfSrkJMpgb/TwKAOz4RUy2E2fs1TRAGQ/y6BtdQP83l8awycCPDVZz9Ee2hT0VN+P4l2
         buiv7H/yep7KP9yCwytW3A1wrfSxoLwLpiBGhBjhp4CAnM3Qo2y3XBvqyEtvh6bHDrc2
         K393vYgE48ZHHEjRoraiE/hf9B/MzCW6T4TYB4KUAEPDYn4Gh8Qa6kW9scF02Zax6Zvq
         6C6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410149; x=1797014949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HHWuxUys639vCqmkoZvTNoRCWrtSeax5DMTkVx+kyZQ=;
        b=z8Ypu/yxes8bUmRbwdVI4Mdcnj72Hgf/CIYWmOkQqmCaE05r8q9PQg8KaunM0m6cyk
         ns2zPbc2qYlOUvOLHUuCS4cxLPAcbcoMCh64ESGv2OhtbLL+M1fgUso7lO0jrrvTiWPZ
         R8r/njthEqWHeY8/EdWBMJ42AkRPgyxWjarLGB0X2kppmVN+j+ZkuoYPbPeDlNdT1O8W
         FfEvhK5TXq6CFmHopH7/LzrngLBZ/WJ2rOdfr1LzRq0vP0b50GY+P0Bxj2QaAZVccltF
         dEtP/v3WbHKs1cgLiZp+18a8tc/d5N/CzpJ3fQte0aCrfTilXdJ6V1wpHPYDJ8wDkSTV
         mLew==
X-Forwarded-Encrypted: i=1; AL+hErHoIqK0nRfjOdwj4AkARrztjnkAu0Fu0tBn6C+ycO66SbVte7hXRP3N0HMrqtZQvBlHFKLF755eg5saoawoT10=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDlnDPMEyGz4sYvValzvDEp9tyDVuaAQvShQ7wUXRd9X8rX/AS
	SzuWMTWx601aLNZCSDc2JtqCzNPqjZ6OWljUbyRLqfznzFR4M42JX7Q9IhrbL0/LjE6yz3FCrfv
	O6KNaFQ+y/NFcfAUfVb74KDAhwFbnLzaBn/IrNRRS
X-Gm-Gg: AZFdTZeiXO00HBlKXZJ6JqOsmrMMZYPTyigQHzZdoVpgnYt12DtXa2789MQNgBaOCG7
	eCBJ1aJkV/b9S/RovohbvgVB1rO9yK5GiagBu8+oVZ96hb+V6s4XLMVXcoLrhGTmGKw/fvIK4WI
	NvnljoaN2PIIrJy/Xz3qq5qEDbBEIwhfRGWKllRd+QO19Fd9MZAocnOdgj83/IcghBuhYSTPoiC
	mEGZ5TE0JY62L2JLpEP/dTXqvr8VQpWVkML8J7hfSSqWK3E2+Tl8UmD7SBo1yQEsCzdorc9x51i
	0EvEXFHDcu9cq0tjeuT1trl237tLFqDUewfIOHTiwWiUYxgRdrCgHBSBw4U4j1ATwb8apfcFerk
	1NdNpv/v+TskiyNC/JIEr4kDKnvFxsgbCqkBiAMQCabPT6Jlev+QjyX6/8Tk338XxcgPVOuuyS8
	1+Mz9QbYn3LeQPUsVPMbPaMKc4/U8Lv1rWqPmXjXp2Bb2HdWU=
X-Received: by 2002:a05:6402:e8d:b0:6bb:c9ea:bb82 with SMTP id
 4fb4d7f45d1cf-6bcd91beea4mr2533a12.2.1796410149157; Fri, 04 Dec 2026 10:49:09
 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <62d1a0251d6eef295df7215f274cce53dec2d6e9.1796329894.git.tavip@google.com>
In-Reply-To: <62d1a0251d6eef295df7215f274cce53dec2d6e9.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:48:57 -0800
X-Gm-Features: Aa3M54rmc56HWwjnoHA2V5la-LXkaKjmvD6qOfB5UabLHMZPY8ZQxCZHfpPAaAc
Message-ID: <CAHS8izMK78wmAiYvsLL4XAamu_UwnyCE=y5+YYDBgHEKSzS6dg@mail.gmail.com>
Subject: Re: [PATCH net 09/10] selftests: drv-net: devmem: test unreadable
 kTLS RX
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Add an end-to-end devmem.py protocol regression test covering unreadable
> net_iov skbs on kTLS TLS_RX decryption, verifying that configuring
> TLS_RX on a socket with queued unreadable devmem fragments rejects the
> record cleanly with EFAULT.
>
> Bind the devmem RX queue directly from Python rather than via ncdevmem
> so the test owns the TCP socket and can install TLS_RX while unreadable
> devmem fragments are already queued.
>
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>

I would drop this. ktLS + unreadable is not an interesting use case
worthy of a test case in the tree. It's just an LLM-ism to add a test
for everything it does I think.

--=20
Thanks,
Mina
