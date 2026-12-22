Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933612;
	b=AnAyMa5p4BJ+4Shm1TpH9QxlUf2pw5GOiN57osy9KfYrvnhCNVml9IL6OpnoXlzEvQMO
	 EuZ8Mj3MwaSFs5P27SyjZZn/2uU10sJyxSzFo0xBWZiuGiTYf/Oj5cakDxnJy36Ard394
	 R9Mlc5BSbU0OysvcC/2GEPso7GzkpKNvJdH9ELFVXmqAZmozQOKcd4Rf7k04eFkxbE2lw
	 zKqdkLExr3dUIporgi6FpHdiF45xwYDvVI7okiWhrR4WwglCOIDhkPjHIIQbM8nds7NPx
	 8mTHhLqL/LRr1vRqfI/5+N0E2qllpqWtv7LDDY3xVMoug1I9IQzrigIXPfSE+/tEmeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933612;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=QBNGG6ejvtAe5T5QN7xw0yrG3b9f2gR+QMHy11NIMIE=;
	b=1OmDbdqPADl7QjVK3XLZJ7cTU6G7o1KSEEuGz3fKMA9jk+dSvv+dl5h0wkfMDkoaKcOr
	 dROwQE2BTY3ywoeboz1RxFadKNAb496QVrL3Ocpb3GnTU4SUpDsLVHR6wIK79geMF7K0m
	 LT1fhZahqU3u9QENy2yxRhkVJxW3MP1JSj6J8bppO7PNACAD2lwIlkQ+8GETVbZnyPXTR
	 96DvAcNWQFDNNSSIv8+OMFAxHBzrGQHI8Vk41DURIQQYSng3k2T0eMLtYH30C9dawDnSF
	 mpRHbAGnV6+yXtHtqmAKXlc0QOHc2osiSDMD/XqxLdBesE6Bq5uN1QVbyOWhyBqn+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=llemBn0h;
	arc=none smtp.remote-ip=195.10.208.62
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE36606A31A;
	Tue, 22 Dec 2026 10:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=llemBn0h
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jtrG83Y3dzKnQt;
	Tue, 22 Dec 2026 11:00:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797933600;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QBNGG6ejvtAe5T5QN7xw0yrG3b9f2gR+QMHy11NIMIE=;
	b=llemBn0hQrTrdS/LVE50KpMcyVFZaO9aAFhlXPnduWXC1cHCoJg4mUxtXfKgFC4Rn2IXTz
	m/wxLSk82R0PVhrEP38VtAVW88xQWTRueQ77nsgHE9xihFzWg2rqCpCvEO0Nc4oPHVdPsI
	HS+Sgz7N1DkX6WcglMV6ZfBAw+74CUnOVKXEdZys7gLjf62mH56Hqdia0ebX2EeD1qMKbq
	/TqORxT06SkkYl9JBWwvbpHfXgTCpnlmub/U5HZjT4poOkJOKXnHBNF1YjNrTUQQzlQgFj
	TkWEK6dqQuTj0MX9Hi8kgcb3LizbyLL5BEIbYR//KeeuYhp8lNYfhCaRnzz8pA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Luyao Bai <bailuyao1997@gmail.com>
Cc: Antonio Quartulli <antonio@openvpn.net>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] selftests: ovpn: fix socket leak in nl_ctx_alloc_flags()
Date: Tue, 22 Dec 2026 10:59:52 +0100
Message-ID: <20261222095952.132171-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221235701.1021323-1-bailuyao1997@gmail.com>
References: <20261221235701.1021323-1-bailuyao1997@gmail.com>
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
X-Rspamd-Queue-Id: 4jtrG83Y3dzKnQt

On Mon, 21 Dec 2026 23:57:01 +0000, Luyao Bai <bailuyao1997@gmail.com> wrote:
> nl_ctx_alloc_flags() allocates and connects a netlink socket before it
> resolves the ovpn generic netlink family. When genl_ctrl_resolve()
> fails, for example on a kernel without ovpn support, the code jumps to
> err_free, which only frees ctx, so the socket is not freed. The error
> paths before and after this one go to err_sock. ovpn-cli exits soon
> after this failure, so the leak only shows under a leak checker.
>
> Jump to err_sock here as well, so that the socket is freed with
> nl_socket_free().
>
> This was found with an experimental script that looks for error gotos
> that skip the release of something the function has already acquired.
> We wrote it for a research project that turns review feedback on
> earlier kernel patches into search rules. The hit was then checked by an
> AI code review agent, and I confirmed it by reading the code.
>
> I tested by building ovpn-cli with -fsanitize=address and running
> "ovpn-cli get_peer lo" in a QEMU guest whose kernel
> (v7.4-rc7-58-gdb76e4b3b62c) has no ovpn support, so that
> genl_ctrl_resolve() fails. Without this patch LeakSanitizer reports the
> 64 bytes allocated by the nl_socket_alloc() call in
> nl_ctx_alloc_flags() and the 224 bytes of the callback set that belongs
> to that socket. With this patch it reports no leak.
>
> Fixes: 959bc330a439 ("testing/selftests: add test tool and scripts for ovpn module")
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>

Reviewed-by: Ralf Lici <ralf@mandelbit.com>

-- 
Ralf Lici
Mandelbit Srl
