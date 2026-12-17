Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497824;
	b=xAkE3IbjTwUXYYm5FukwYNpEz+VuH1QhsB8Y8byZ5qywI5sIeoEpt/W3EKPAV02lSzjU
	 XeFJdMswA0oa7hiSU9HvPQnLu5Kn6NLOoRQvuFLHF5YQ+cKtF++gbkC241cUoG98zQmsa
	 Bt1se/lVNDYeLz5nlVWaXTVRWEs6fNoa/THqnXi2Ro05wWuzJ5uGfsX0GRN4EwBZovUaX
	 nhWEAWu95K1QRln+6e1Gs6qLJghOiXoxBhEIISGRWV/jShiKylbUX/48rrmeOs9dI0LQT
	 H9P12uaF6lqDlGbENSOXDTykn5DXPADC2KvogsKcCSXU8/k8BdgGgvytbnJbgMKMhaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497824;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=6qrqdeMAUn+KqMo65HqrIVFj4KekzQNcMCZ7s3iX7hk=;
	b=XT+uKKJ+GjiohjnsATJcrxV7XDuby3obA6b9w62kYeR/XsA3cvAnUilaHr4jZT88q1kd
	 eGMAy4Q7zGSaoemXPY3rGyVax/iHUnmlqCVS3NhJlDBdaVdTSRU5ViCY+8BD1h0S3dI7f
	 bbbFHCKNT2oXDujevOyn8dVY3CfNwQGqQpX71QV3/piGweXvE0bb06ERtv/MfhoZo3+Or
	 lXv8NytmaGFjCjXd7CnWz1v6A2PQ7Ne5XoWOGJptXKUmMZwr6rxLdfzRUMXpuenHGs3yq
	 vJ5DK5OSzyF+xkbkf3WioyngpwzbN6wYMHwDqZ/qHPMsJwjJqoGA/UtJi6pQXwBK52Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b="Bc/7JZSX";
	arc=none smtp.remote-ip=195.10.208.42
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F290606A680;
	Thu, 17 Dec 2026 08:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F290606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=Bc/7JZSX
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jql5g0JB0z5vQ1;
	Thu, 17 Dec 2026 09:56:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797497815;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=6qrqdeMAUn+KqMo65HqrIVFj4KekzQNcMCZ7s3iX7hk=;
	b=Bc/7JZSXxyzCwotvvx5pR4Bv7v3gixD59u5nTqasmVvkbW36Jut8C+PT0gEz6nDsDyKx4J
	mKosIZoTvoSTEOW6gF6o7mc1OtFt1jJ5GU7TnE5/+x1N4y0/kEdd5IMa8Js3ktiXzL03n9
	dANvp+KDRyywtKBMX5waXG/R+ZBT87v5L3vfdQCrOgaXZdcRASoL4VAzzAlVYbRCOPp3N2
	iVd+2Rcfb+VgGyAF5XZ7nd3wTk6I7ZSDTT7/Kkz+UjZaTcup+LEtudOHSnmE7/HO3HAe0F
	zxmrwdPCS6L/3TL5oORngyWeM8l5XOFenMHFZhT36fg4c/kNBzSrMfL5W4Lnkg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: Re: [PATCH ipsec v4 2/2] selftests: net: add a test for xfrm policy removal
Date: Thu, 17 Dec 2026 09:56:35 +0100
Message-ID: <20261217085644.104192-1-ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayOZ-aOoR7-o4DLQ@gauss4>
References: <cover.1796810617.git.ralf@mandelbit.com> <d0446c928d1257025f200b2e71bf8cb5566518da.1796810617.git.ralf@mandelbit.com> <ayOZ-aOoR7-o4DLQ@gauss4>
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
X-Rspamd-Queue-Id: 4jql5g0JB0z5vQ1

On Thu, 17 Dec 2026 09:14:49 +0100, Steffen Klassert <steffen.klassert@secunet.com> wrote:
> Please submit selftests to ipsec-next, even if it directly relates
> to a fix. We need to care that just important fixes go to the
> ipsec tee at this point of the development cycle.

Sure, will do. I'll send v5 of the fix alone to ipsec and the selftest
separately to ipsec-next.

pw-bot: cr

Thanks!

-- 
Ralf Lici
Mandelbit Srl
