Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148769;
	b=DfVYuYco9VSf+1NDqqNYLRLZYs86mz8OflsSaO1P564s+pKH3LAhMNn+w4ZOQPZN73ge
	 yxD85CKW1BQCY9hwp1Mt/xoyAQd7RWMEnwSCO22gLq9b7YvpiLwbHQ3Rv4ngMY/7WXgjv
	 p/kOTtsS5EXPw5Qy0/Qyl4eoCi4cFiuvExC5tp3IiVjT4Le4K/Y2xU/DbTiATK11k55Yz
	 T6NQWUXs6KRinuDZcf/RdYkPIhxx+Dkm2UYv9qGh5yBxL7ja0NclhWrQ/5uB/QfAAPhD/
	 QluCWLa63X99+JGVV2nGyFt4KixDU/LTu3If7Oxmfy2xy3BxPnPxYE65X2J2b5246BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=quA15kYkxUraqRdiR1TaGaopnrXQuZGLADlxdyV1b4k=;
	b=FClkpQlfiBCh1emjwmsG+EzedWZT06K7TSwwAnLtbwopvhAhh5+G0V3+f2j60kEv/iRL
	 F9R76UL3ZDo241A7ChUvwOSAkPsQpaOxRYiZPR9EMZAstDriePxHZf1W9Z9rNNi530Hq5
	 b/czUL90WQoPdXX9q4jRl2GVi5rFITasVgXwKjVUguNmd1VLPDMDREFBkVW7C4GYaEHmt
	 4hqrS12wr1ARVPfsweioP3EFfS2n1J6HvYyLf47hYSXMsEPVW1bHkiR3mlqpqn5vb30pB
	 LkIOYmlPUoZWHrgkOGw9UUmmgSB3coWzJnTagfg3rBCXiRzY5c/Kv8ZzTI6U+6UlAJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoqmAqOB;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42B1606A327
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 07:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C42B1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoqmAqOB
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2761c69fbso3984647c88.0
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 23:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797148768; x=1797753568; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=quA15kYkxUraqRdiR1TaGaopnrXQuZGLADlxdyV1b4k=;
        b=zoqmAqOBNAzESNTt1EHXL+tTZ2KkJYi/Rt7JJ8Xd2nTAlF4JLpu7amrzVUWWGkq1sj
         vPCRt4h1aG6Ae98ow3Vo1hJsB6TNLCRV7/Bf4qPWmjGit/gNgot5wLFexgbWAbtf7FMm
         I6lJyn2rJWwdm68T55MIYeV3NzjtZP0Vo46dL9vkD5fI4sGgh62w0uWswrlW1AuHlb8P
         wCFM5uXYwlRjW/3Ju0HCBrAEOj55E0whOJXB7ueTP7R9o7XwVIzbuTJ1AQtDJULIvfNE
         +en+xQcyPSA6W5NrIzQHx3Z+nQccst60oiTO1fS5ZgTScqvPKWFwEpkSrHmj/+fYPA+w
         UFMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148768; x=1797753568;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quA15kYkxUraqRdiR1TaGaopnrXQuZGLADlxdyV1b4k=;
        b=u3zzAMCBs+GOwMqBt7bF74Y44TdUyyI9KXsw2PLx0M/8AYzDJjlc3a20h3CItF7pW2
         +hTXhxpNAL63BmBZo3zJYcCt6N9NzQKkR2kxhJAcBH6sbpWPg1t15ehJOYW2MwHzM8f1
         XEMpRrwl03NCQVpUMSuHZWxS9riwRxPW91cKCHvdfXb4q8tH9OjjNsg+4iOr9mdmyx56
         0aXTYRFRIczH2Dmug+1o3gxAvJj7990h2AVF4M9tIgtbixHAXMny1w36pVqpaJLJfe4y
         2H6SugExDU9L+b+276jNzHWsb7dS+IupA/7Awd3TqXEu9jqb38J3b9uMSR/BimB9ff50
         lCxw==
X-Forwarded-Encrypted: i=1; AL+hErHv1TTnmcI1rSOZFpsRyRc6nph76j/+SU8J198GB1k4l8SAYUP3yyWpQimCCRBCcg6PHYVSN1pEfSZYxY0y2u8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHDY6bYCtpSNMDXbe/I2I1TJEzLaZULcj5cAQlTRmZ69pibpOf
	nxccEfwXgwkoQ16GMeY8pmC9MxfBpy++RX+No5QI4qVyJoOv76Pha0+3
X-Gm-Gg: AZFdTZeCzKHUb2f5qDDy/8jC6qRydkhO/ZzoUfq/LATG8xmHWbnX+0r027IkO4YTfVc
	iwDdlsubO/YTzhp+iZa9luNzwgn3d5HXZh1Paxczr0/5lJBDZ4PM0HNTMOxUj7A6AKdRh5VQ2Kq
	OuAvuMepSnTs2YKLXfqLvGevAC2GJkf6bQ7IB2Mquj6oaESMLcvbw/Miztd7qQUAvfFZngeF1A7
	/jHbdUfGDHD1CFrY3mf0QG+dPzPPt6fnSV5fzYBEXDZcVRNgk+QZB1ndreLMkUVowLUxSRG0fLy
	wgsjOUlucC9jtDpQ5tIcH1YETXb6xjo6rqC3FuD1ismQE24hqqSPH5Fm1refMskj1TkHE0XjDv8
	38SH0L1eRS07PhKliWIk2dr3PStLGXQbfC+n7k/5qOGQXhZKA0uKmNEWHtLRSHFYVgdOVqN+MZ6
	rVhSIDPyntC8tjLque47ZpNNRRJouYeifWvWpJqEwWNdFzJFOIJFLFfVPPxnDIR78FJVJ74X3XW
	Mb/TnFdNCEDnRkxeI0IxKosmuAN93B+MS56QJPOOK7v+oSrB+XxpHhfBdclprVcXb5W3L7uMuzs
	xp6MfPZOWRXGEWmK/afguAt6qvLniJ4ALC5hpllr4AsxBGBnkFg=
X-Received: by 2002:a05:7300:7c0d:b0:389:9f31:5600 with SMTP id 5a478bee46e88-389f640099amr4921562eec.38.1797148767689;
        Sat, 12 Dec 2026 23:59:27 -0800 (PST)
Received: from gmail.com ([2a03:2880:9ff:66::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d763csm20124069eec.16.2026.12.12.23.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:59:27 -0800 (PST)
Date: Sat, 12 Dec 2026 23:59:10 -0800
From: Narcisa Vasile <narcisav.kernel@gmail.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next 1/2] sit: use gro_cells on receive
Message-ID: <ax5QTsfRC42NsWEE@gmail.com>
References: <20261210074300.10401-1-yanhaishuang@cmss.chinamobile.com>
 <20261210074300.10401-2-yanhaishuang@cmss.chinamobile.com>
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
In-Reply-To: <20261210074300.10401-2-yanhaishuang@cmss.chinamobile.com>

On Wed, Dec 09, 2026 at 11:42:59PM -0800, Haishuang Yan wrote:
> ipip6_rcv() calls netif_rx() and sit never initializes
> tunnel->gro_cells, so unlike ipip, gre and ip6_tunnel, sit does not
> aggregate received packets when the underlay did no GRO (e.g. veth).
> 
> Initialize gro_cells and use gro_cells_receive() in ipip6_rcv().
> sit_tunnel_rcv() already uses them through ip_tunnel_rcv().
> 
> Found with big_tcp_tunnels.sh, which saw no packet larger than 1500
> bytes on sit. Tested with iperf3 between two netns over veth (sender
> GSO off, receiver GRO off): IPv6 over sit goes from 17.9 to 26.7 Gbit/s,
> IPv4 over sit from 17.8 to 26.2 Gbit/s.
> 
> Link: https://lore.kernel.org/netdev/20261125161807.88675-1-yanhaishuang@cmss.chinamobile.com/
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
>  net/ipv6/sit.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)

Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
