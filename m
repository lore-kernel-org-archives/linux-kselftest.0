Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701229;
	b=dYxGjMIzq+JgYKAiTx1kRg9ijUi13SnqZ9uVg370GF5OayKRvg0zA1wnGXHvJY38cSRP
	 Clb/wgyBsI1rEcEEsejdTV4Xud7kYotrbNyr6qPq1ewP+7VQLEuM5PytHDvOnUndRPvRG
	 4nJPMds1J5Av/x2bUAiGHROeN72D7k9JFlHU5skZrNCim2KIzLydyMVpBh1ntaS+pwyhg
	 KElCpo8azg6OEKAoV0Pg9SAeduoJBtzIbuUNezVC3fDbCri0Puq82zvOE5sqV651Xakib
	 vK30sS6taslJYvrNoXTz8qL4kBRodVVJbLpogiir6PIRN8kD86iIMZXXE1w/3Y96P5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=Jz3nwAWG6BR2uKbST77Itkx2uWVw7wjCYvHIrq0/Vdk=;
	b=ZLnQjYP0WQ5tqSxpTG3RYtnm9Mu6ZzseIZ1wwUIpGf4xZexlhwiofana6QwEX8TYCU5R
	 6EoxVpRZ8Nw/aJ6PfDQY3oK3iMV40X1+nRJsx0Xf/eg36hlBy5eKbxPbESdmCyehyYpQm
	 zjv89rnixnc2xqGXng4gDu+Bpi4NCqDeKNYpiFi5c3nMHaGp7VaPus+Mrv4Rao7EVSxGc
	 NmguioJxecSqBptyfZu3kIgkTB/luIAe7MzlI91FYaRmjKKfOFW3DGFVn/lxiMpfcF0UT
	 Qoqbb5BuUeHZasuxUrlmOXxvcM+eu3ey2UEzUf5Bk3jcovmVTfqvtZnU1vNOJ7fhfNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y/scmi70";
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D1D606A334
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 03:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D1D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y/scmi70
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso4920993a12.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 19:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701227; x=1797306027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jz3nwAWG6BR2uKbST77Itkx2uWVw7wjCYvHIrq0/Vdk=;
        b=Y/scmi70dGy6eSFYXYwft8uADMZDrpbO0JRPkMIYxU5L7b4omckdrRTkgsI+BCMxKE
         TQI2Z+PSDelNLIQTQIE2R2z5SGJrKl/41SoMJ1D46r104+EdIjxKesQQ4evrHa3e0t9H
         +USdem5jEEMtkA6xY+UR4lM2UilW67EzTXoQtmJMbOFkhTniPX0qsCFa2XQCF7hZGT4i
         RqOFkd4yGHqSDYKGcHDdIgjc9yxg52YaMqoUCx2AGPXSfGZOeLwiiukIjWVs8t1eRYKL
         cYi4F7lsBs9A/H+Jwb/QxCxRT0w4LQU5GMdFi7WTcQZrxccyaeIywhaDi0jSebubTCq0
         xuTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701227; x=1797306027;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jz3nwAWG6BR2uKbST77Itkx2uWVw7wjCYvHIrq0/Vdk=;
        b=qjY2kZNYgf9vz614vuY5RDX6oTIZX+2scQ4nY3ZhBhceyHBW4Pis9cUBcfEV9dvLEZ
         qCpptw7pWS/VBQxhwq6I0DJSWW21+tELEHZTuWf29BH3I17DrH+wvmv4Fd1zpYte7pS/
         a0rrx79xdJkXjP63Bldzn/32zEnUAFFYRn9qR3vk9QTWr0JkQBIfYavXIYBLZ7Kr4dK1
         sStak9oqRyDAJeBw1G7x/6te+4EXVFPgCr2xNibQPVdnzl4+FhKNTAqsswnHId/zpjN/
         F/uRgl7mG5EDVbSzPRZmFmeKEhJ5zPx6mu9+hLvrbi5VsK+ke3WMkIcQXlrFfps1Odf7
         Cbdg==
X-Forwarded-Encrypted: i=1; AL+hErGr2pJa/Hj9lWyy+iMYWTiQooRKEXe+wwaxi6S02+kop5a72dEUCXn+da6Zp/rXUu2pQeWHE5iyCDqEuTipmKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHClfktmFZ/fqRA+YOSmYSDS76cgz87JZAk5B+q9SfeoD2G8i2E
	p/qp2MKc95Y/TXBfu2Q29SzT0/m7Voisc1YoxN0rdejRcoz8UDe+/sWD
X-Gm-Gg: AZFdTZfLtq/IO1g53bU5bIJZMz87fFEswX7ujS4cwTS7w+/LyRIsZYWqFgjXyEU80Tx
	gPuJjSCdh7U9TtxcQEU3tO9lWRj+eZVHt4Iyjx4rnMbk15cmSK/8C/TvS1APGWcQppIzhbzBN35
	eAGUYCu129/mm30462qNYfQ6nigAMgjpKf2Zch5Xrskt1Qed04yqUp2dWKkPrGEGQiTkQgUquhD
	WgJPmA9oz+5+IWi2IbQ4tGV8GImuOcHVTpKzkVsOemgJfCocbFFsm0jjXkS3QQZioDOn3xVLx/5
	5oNg9ERU6mgQYv5pI9kBPzCCp5Udxrg+zhGHXyBywEKEjae/Qh7TXMV8jrDzAUwbUv2yyTefcQv
	IjeGnC3oWXSxJAMy9hgy1Q4lN0tFsmR4qfM6TeEX97fi7qaWZfzYQego2mgZgvTDp7+zs6ls7fy
	4piCM05PxA7KU9dmYD7Fqn6B03YCI8JGpvKa05FAnIl/ZFOo3IWFOW+/Q3S8nhiWq1czN++RUIV
	ra+u/VAgm0H1bOhb2bXMi7BfIywTudLW9DPDanAjiv6hRWVaEclSSLvcC8gaNFmQvirwhbLAv5z
	MbxBnhUHcHj4MiYAFXtu3N1akHnFZokj/BMg+KmVihaTKNP09sKvgydzHlI+bO1HZcwfOgWsGQ=
	=
X-Received: by 2002:a05:6402:458d:b0:6ba:92c3:fef7 with SMTP id 4fb4d7f45d1cf-6bcc0d6bdabmr6855205a12.19.1796701227490;
        Mon, 07 Dec 2026 19:40:27 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bd749898e2sm45452a12.8.2026.12.07.19.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:40:25 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: Matthias May <matthias.may@westermo.com>
Cc: netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Florian Westphal <fw@strlen.de>,
	William Tu <u9012063@gmail.com>,
	Meenakshi Vohra <mvohra@vmware.com>,
	Mazin Al Haddad <mazin@getstate.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v7 5/5] selftests: net: add a test for ip6gretap and ip6erspan with VLAN tags
Date: Tue,  8 Dec 2026 06:40:06 +0300
Message-ID: <20261208034018.216108-1-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <10c07f01-a7dc-452b-be1c-025a8ba28936@westermo.com>
References: <20261201005941.1536429-1-littlesmilingcloud@gmail.com> <20261201005941.1536429-6-littlesmilingcloud@gmail.com> <10c07f01-a7dc-452b-be1c-025a8ba28936@westermo.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Matthias,

Thanks for pointing this out. I followed your suggestion in v9 5/5
and extended l2_tos_ttl_inherit.sh. The existing cases cover unkeyed
ip6gretap. I kept the hop limit and traffic class checks for keyed
ip6gretap and ip6erspan, and added COS checks for erspan and
ip6erspan (v1 and v2), with IPv4 and IPv6 inside, with and without
a VLAN tag.

I reran the extended test on updated net-next d61ae230f2f0. All 72
existing checks passed on both the base and full v9 series. The base
passed 86/100, including four COS failures for IPv6 mirrored through
IPv4 erspan; the full series passed 100/100.

Thanks,
Anton
