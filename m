Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924033;
	b=zfE8/6d8GkDu4EeAKrjbMSJZm5wF6l6s/B0MTjJC8s6Q+bEoDhLsXrSqiYYDa/jjAjYR
	 14SpsYj1o3t9HrLyw7IlPx2F2/F1QbIyN4cKCpWaWr95ilDqUrczdBy+CgYBnh46ygXw6
	 N99ubJQkym97anDfQgUlw6C2tzZrHTKHMyALC7E4CHuVjFRBdwaQwdBuCQ7temptzP+o9
	 zZK9/Nij4IUqAMsFn7WURZGHEnVaP3rEoFNV39xmbQp5xeh5CywWZclDe2Q3VwzxH+2ks
	 lf2KgG5lR5LnmUUixg7GuT/65UiQ4QPhKxZO7ev7+JFHikw9l0ws3Lvyedi5ptkPJSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
	b=n43KCR7w6+HHZVbo/0kQGaQSSg8LYqV0QmaTGcufjoQPhq2Jf0c9nPvGIwTma4fMyx9X
	 1/6+njord/sB3UZKbVLnms3YBYyitTsH2fz8ThMW/T9lqSHmWkd5FDSno032hryOHT71v
	 WeeeSRut8NPJVuso2AQDXv++1ceegiO7QdPKhGSnxdJCucqDqU2ZinPbrQetZ3DzE9MH8
	 aabQk9ixGW9IfPnraw7PXIUl7tasiBNlMkZrjmH6RgTLzbRYTpItNqi1g/M7aUZ4DB8Ue
	 rDsiIMcdH3Ch/GsHJoA+eE3VAhCMVR3vOiFHzlKHNl/Fqq+imqP4sp1HhTvlh9fO7Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=eQehnOGk;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE8B60A263C
	for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 03:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE8B60A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=eQehnOGk
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so13952280c88.0
        for <linux-kselftest@vger.kernel.org>; Sat, 28 Nov 2026 19:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1795924032; x=1796528832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
        b=eQehnOGkzF5slz0CNlJA3yQ+oq/1QHVsrdomrAFmTE9eL2Z+oRgtFpZ56jp0MAzSYA
         CZHt8lwmQuqT6PbUqam0xlTNyDtu3YMdSbpP08E9Fj9Ty9fIT9QtIQFKH4Nw8F6AXy89
         wcnLWEGfsZ+RUveaqaevRjncWrZzkx7hXtdAF4qrCOzUZCk0Ys7yp0tqWcMVOUlbphM9
         iAtW8WRdAkI+PQkNedOSX8QpTIAvkpTxR5JtwNspDUYZJ5mcoS97OTqbAQRkZ/+sXm4G
         L9FweQyGG3MHy4Wjn4ntSXYITgozaF0DcsIYtO5scU3EYBwpMfv1XHBcbetPf0eUoJTB
         Csgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924032; x=1796528832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFFohzMJhqNYhaiOqAvHi+nHcxA5zUB6iP9YCFg8aRY=;
        b=0ZsVrizAPQFPUOrzdOHQHLKj8F/pFO+5eASvoBsWeLPqOI5/uAKT5PAsh5cxouSGB/
         QUh6wzBw74IpGzHTvBH8fcK+D+nUjofIeOFOjteU/Tb10MLocoa6KQP31tm/jvyKh9M+
         bQfBojSRfZVnatmddEfgdxzGyjEAnOtmt6AUFIycLXQdalW1Bl/AQBoToo9E8wC5sDzt
         p52KVtZLilyzVOY/x24KvmsePaXgFkNMJpxcxcT093t2xQRQ9BZ0FqZxz4hN9H2Mbre9
         zg9iGJauIb81cDZ9WnZ6yBDiOgaXPLz4PHfYqhgwZhiYrkB/Erq/5AEuvKBrhYQU6cAw
         raPQ==
X-Forwarded-Encrypted: i=1; AL+hErGvTkynpfi0mDP2fgeRQYb/BzlGBNQpnAnDA1aGwUBgfzM+56EC/IVppGoEicH1TGAcmCKlyu0I/7LehPZGRJ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z89Slj9mZ6hPNplBixCX5IaoJuMQLSaqKT2LBT8FhnYDm/b8DiM
	aVkPijxadztHaj4d4FS8O8Ht3RYhoIhzW5EddUDJT+WV94ispuyTNXzJgkt2X0+bSy4=
X-Gm-Gg: AZFdTZcF/N4Mj7wuqHd9jIhv+cR5lhgwebs/NDiMRnNqT4EpbD+tuyQRgGXOrXa2upN
	1tZHogtRRjpFbwmxfLvNaW9RB+nczSdS/2noe/3gXFZu7aHuhcIJXiGtToGDLoyjdnXemujO2B6
	uX3dZuxky3HwUvumQVzp44Tpsx6P7sxKxoeABVfBkaIP9f9CfVE0/uvdNxnh1OGAjh9eJGlEsda
	cTldZMZhO3wdKs8D75YWMRB1MJJmlg3s7bDE78YtC1Z/hqPW/pnpMUBdJ09QF8m56y9QnUk7vWY
	GUbdA1jP8yB6sSkRiSg2FuOVUER7bUjC1eob6HQNgOFn2wqtBy1cjBv8LTmwRaLWNlaDuqtB3v/
	tt8LoZ1OsyPODJJt8bGBZ+5MLwyEPGrilJ9FhOyMcRJJhQwgVhtz1x6WEmpYdyQm2fZi3Pdy2tW
	dhZrkbpfZxYbz9iZTGagSf3+8E5PxqIjcLBKCW2bW4cNtABnuEEyIJW2+7j7M7tbOEDajvEryxp
	2orXvy1gE3hRG7u59yl7WhqEPmmN2x61yUtBnG51q4icKViG43uqDdAVf7CSdYsVSizNYFscTlB
	aAVc1hyv8V2N+VnxgnGyYvY3Q73Cz1IvWeOK62ynReVhjz1cU7QOJZgKrhOr/i1/DeiyigrGBIc
	zhnsnSMuXHclFkvi1vr03u/m1PXs=
X-Received: by 2002:a05:7023:a8b:b0:144:e535:3ef6 with SMTP id a92af1059eb24-1b5568ef837mr29970293c88.41.1795924031945;
        Sat, 28 Nov 2026 19:47:11 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm61119077c88.4.2026.11.28.19.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:47:10 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v4 10/12] MAINTAINERS: amt: cover the amt headers and selftests
Date: Sun, 29 Nov 2026 03:46:50 +0000
Message-ID: <20261129034652.1853485-11-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129034652.1853485-1-omar@blockcast.net>
References: <20261129034652.1853485-1-omar@blockcast.net>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The AMT entry lists only drivers/net/amt.c, so get_maintainer.pl does
not find the AMT maintainer for changes to include/net/amt.h,
include/uapi/linux/amt.h or tools/testing/selftests/net/amt.sh, and this
series touches the first two and adds selftests next to the third. Add
the two headers, and a glob that covers amt.sh and the new amt_*.sh
scripts.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 MAINTAINERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 05b2d9e36..067271943 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1506,6 +1506,9 @@ S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git
 F:	drivers/net/amt.c
+F:	include/net/amt.h
+F:	include/uapi/linux/amt.h
+F:	tools/testing/selftests/net/amt*.sh
 
 ANALOG DEVICES INC AD3530R DRIVER
 M:	Kim Seer Paller <kimseer.paller@analog.com>
