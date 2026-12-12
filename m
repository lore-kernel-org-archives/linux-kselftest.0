Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797108110;
	b=W3Qwun76hvYTG2QKyJeHR5Ajs+x4aGNPIheZlgJQrgYm0pyk2HM5Kf3vvpREPbjh7BYz
	 UgUlc9krjLMEWh+jtshZ7QqKTrvrsdyLIyOltNa2FfYfKZ0qA3Zrp+TE3pzFs9PmcHlTV
	 zIQLbAhNS7Fx04WwTT2qewgZq8e/OBvasGw7oGhC50RXkfEZk26z2/VlJznBONTg7Kj+x
	 wXps1hbznTgAbGx2nSQp1HmExQiP9zETWWQxPl9yYsUDnnSoDuC5kLv8hsXHrjhakzAdt
	 OMtN9ggYBDqpa1qRSYvffFioLTfa3HSiknHEK+YpTdCNTUCH99bkbNoMf1Ma+RQU8aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+0l2ySHPcNpWOWTlzDfp58YBTe91bmz80qvz0w32Wug=;
	b=wnyx3eqUjOk+S9ZQGXfBlLN8RdTHbLBWhhB07+mRKU/Mm/O5sT0+O4x3USJxJ/1mRBOS
	 0CXVEkX0Qn1PNAbfGnoRd+DhXJPCUgmHRAHkjDLbZ5N57zdqJEjZuLQNFOWeoSRi/Enzc
	 rwT8c4i6L0/94mtCBzjrLaFJi8VGVYnnTtgDEyJ+XyZ5NGsYij/Z3zRtmoQH4q5BXOSJP
	 oPCzoAf2lPkzjzRbNrww4LgSpovM31ohS/7YbbDFeHZZjrnVPKX5lMaRJebdW9E66+vE6
	 NkC9uV6Rop54cAQQ5RfoUR+LXxZt1WdlyTrsujKTUiK6xWyuOXY3VsTdgZqZwjgcKAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8PRA2Zk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE87606A31D
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 20:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AE87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8PRA2Zk
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c525b413cceso306576266b.1
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 12:41:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797108108; cv=none;
        d=google.com; s=arc-20260327;
        b=TuVULu6PNzdvI5GxMgRQ2Q2vovwUts66FXtZotbHvf6y2TAg0VqGIMb79LLJw8kTv2
         9TSzVQHhudTjKLYk4gnOLvOSYOFXrZVaq+uc9lVODme4o8xWnFzJ1y9QqlFt1STOVsAf
         3ZcKGLotMlkL5FF1BYgZU7gvfFgNu6qXmQR4ErEKyCh84Ik6AK6cXSjDhEtkP96Oeaj/
         jAAgz51I5xv6ruiFgyGaZZ0gUclSsD3NDIsbX/Gbe04C1BsMSe0EAkzkoGtU76pNF+fG
         V0j/uy4KdSwcC0CzpkV5SXV+1bkkVriMdh7gM7ux8dkjgRmkjZwyFzVI2K2htQoEbe7s
         DIuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+0l2ySHPcNpWOWTlzDfp58YBTe91bmz80qvz0w32Wug=;
        fh=UzjT4eNM3AnkhcEEIMpRvAiYmVJpQNZ8Wkfakxwnz6E=;
        b=BQn02xCjdXQCXrcXURZwiSy+l9GMtUfy1HjTeFoLH0gmdFd8IOkrNqMmhVVVV4pBpu
         yNydGjzHt9pt/HlWo/6BbIMczRESnCT7NEefMNCN7Rdwe7u0+0vB4+v4lUDR1ifTGk3/
         7gQ6QrcMZZ2DrUc9AGfmwKUiuQUUld8hPovOdyYhrT+Ox/7+PKA0WeKL6zi7kAOXJFbz
         NibwArEnMm2FvVlwOTdUYGZPGYtL2jz95QDk2xDAmdTgIz5SL8NTXM92zoNGUhXtYzyl
         Y2uJ6aKSjfO35nKu+SFUb4Ks70Bo3lEOwQK1nC1Ly+JkAcxZOqO53JFhqEtEZUDbG7RX
         lsUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797108108; x=1797712908; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0l2ySHPcNpWOWTlzDfp58YBTe91bmz80qvz0w32Wug=;
        b=E8PRA2ZkvuQUrnsI/qbvocXvWP/0oVebl44cFkNW4QEiBHdEN6oJUbcovmo45cRP6O
         4B/fiCf1U4fTH/eS01jWO9e0f7Qn0ztj3k5U63qDy03Q5miYqSyoPgwje2Sg7VcP97WK
         UJ/EyUAxifiZz3cjiUggwD/84UZN2ETuqsCzWv6Kequ7xKPtYYPi9l9YucGtBw4KGM1c
         8lpeGV64njb+kH222y9zWp0+yYPre8R7YGMN5T4cOX5q7Njs4tgcQFKsKG0I+T9m6nv1
         pbMMQ2fHzMiV11hWtJpvSkyb7zaNnixuctiCs/PBu62rvfey9ndxqlJzm5ptU4I6pzpQ
         fwsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797108108; x=1797712908;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+0l2ySHPcNpWOWTlzDfp58YBTe91bmz80qvz0w32Wug=;
        b=VTAgvt/a1XTk8C0RKYkj9pSr15CymqiLJ7uKzlND7t/dgax5YeTtQLzF71c0EEd9L/
         68ADa1rd5sPFMp4aw/C6T6XiFHBtag21O9PetSVU3aHGyg20LxKi/mkC59qJJ63zw9FI
         NeflRuBI56eN0T3QoWSMGqgazFvJKilD+f9B4juvdfvBeHIxH3z7Md8aBERBdyPOdXzM
         +vc1pOG3Q1ukLvpoKrB4aru0h+327giPuEraJi8G0c89NOqyXsCdMzJX23esVqIqO8H/
         6mQoTsC7iokxCNLkYIB85RSdfoQz5YfuZYzgQRpY0l5+eWQqxP3QP8nuo4BRSSEzRWDt
         uTSQ==
X-Forwarded-Encrypted: i=1; AL+hErFGslBya9NKPUehGOd3YTiD+ptGIf1SPpN2yUl8I3SmBLOZXBhPV+m9hwbhrq+3XsOczcIz0ONMX4XtRN0dBVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxedtAL7hBvLUwTzZ8yKjouAsZhOn1JxvgEoqLwZrftZO7kxrB
	2ba02A5OWpwYD0tlkeyO0uzzvjj3LzEB2mHkRc6zeXqbdvwyKv5I3EvK26yK8qMJ1/odGxromtJ
	Y66otI+rJWJzlkfYZNmsW33lMXdnTB8M=
X-Gm-Gg: AZFdTZenC+YI8N6ZjknQAkkXBHIkCDzbRnN5mHy3hcMh0pTZWMWxdeZ5KRGfKtWBQ4A
	ivBCiYjhKSDNWpf74E3rN6znaghBqUlRvIQiutKYwZ2xmYFtbzfv3ndfWfmUxRJijLtfGKf7AEt
	Lm0o9LtS8oJRQyiXivpNo5/iL4DQosXwHDkWVFNJ7uAX9Kl6NTEGmYx2S4C1cB41l79CIqV5nKL
	nE5m4WFofye0WLzr2+O/Mu7XyTswFLgBKw6dorzScDEwZRfbDQY5bvYEtHpLS3fmwpLpnkxC5hD
	Oi3+IUqWNIke6UaiOhbl8I4XBG8Zm+qr61fn6+Ss58r52J8iT8nIYz69dCjIRLXckT42zOuRu1D
	vmfCg5OY06n2CtORkq34p8AY6QJnYDcLoUHdTlc4ogTKcyIj6VWmCEOP9usy4hH2+sQ6JHoOhNk
	4YVGMODV3wJW/pmCzlTCIIxooQ1yb68wiLdn76KMGkqur6+wUQJSJ4TcCFL74TcauaQIfPD2XJf
	3eUNVIYHcGFDxBHEGwqzRpL1pqb8F3B/iosWriB
X-Received: by 2002:a17:906:7307:b0:c55:53cc:a873 with SMTP id
 a640c23a62f3a-c55edd724efmr181139066b.38.1797108107724; Sat, 12 Dec 2026
 12:41:47 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208103007.26866-1-dennylin0707@gmail.com>
In-Reply-To: <20261208103007.26866-1-dennylin0707@gmail.com>
From: Dmitry Safonov <0x7f454c46@gmail.com>
Date: Sat, 12 Dec 2026 20:41:36 +0000
X-Gm-Features: Aa3M54q6y-iCLGSQR5oB6eJjcAlBvlVXG0pLYYSV8uomleCsVv0vloUkPaESz_Q
Message-ID: <CAJwJo6au-1+qW2fwCvApSU3Qz8mu3p3ZpOYd1D58WOouTvNayA@mail.gmail.com>
Subject: Re: [PATCH net-next v2] selftests: net: tcp_ao: test listen socket
 RST to a v4-mapped peer
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	davem@davemloft.net, willemb@google.com, horms@kernel.org, shuah@kernel.org, 
	dsahern@kernel.org, rastislav.szabo@isovalent.com, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 10:30, Hungyu Lin <dennylin0707@gmail.com> wrote:
>
> Test that a dual-stack listen socket replies with a signed RST to an
> IPv4 segment from a peer whose key was added with a v4-mapped address.
>
> Commit ef3e21c61baa ("net/tcp-ao: fix reset key lookup for IPv4 segments
> on IPv6 listeners") fixed the key lookup for this RST, and a selftest
> was suggested in its review [1].
>
> The server kills the accepted socket without sending a FIN or a RST, so
> the data that the client sends next reaches the listen socket, which
> replies with a RST. That RST is signed without the ISNs of the
> connection and the client drops it as a bad segment, so the test checks
> the OutRsts counter on the server, and on the client the bad segment
> counters of the socket and a tcp_ao_mismatch event. The case runs after
> the netstat checks, as those expect no bad segments. In the _ipv4 build
> the listen socket is an AF_INET6 one bound to :: and the key is added
> for the v4-mapped address of the client.
>
> Let __test_listen_socket() take the family from the address, and let
> test_cmp_getsockopt_setsockopt() compare a v4-mapped key address with
> the AF_INET address that getsockopt() returns for it.
>
> Without the fix, rst_ipv4 fails:
>
>   not ok 15 listen RST: Counter ao.netns_ao_bad was expected to increase 0 => 0
>   not ok 16 listen RST: OutRsts counter did not increase: 3 <= 3
>   not ok 17 Some trace events were expected, but didn't occur
>
> Link: https://lore.kernel.org/all/CAL4WiiovxhEi8G4W9F7faF9COPTaUcjo_1VF2ObJpbUB0i1ibw@mail.gmail.com/ [1]
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>

Thanks for adding the test!
Acked-by: Dmitry Safonov <0x7f454c46@gmail.com>

Thanks,
             Dmitry
