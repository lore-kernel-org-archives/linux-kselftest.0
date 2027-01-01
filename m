Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770491;
	b=lOyAIQ+sglPweEZvTmL1RAHmzQH73uD0AWv53bxVLHdCfHEom+In3e6dBM+Xr5fJP9br
	 VYyabUJBfPGxd1R0pMt/uoY9je34rQZrytLruoeeFfdQgTnRmQuoyOIwhXWxoSYbH09QQ
	 DWO4a5GnTwI2ewJRMv7Sg2K0HV8mJkF5yHkvcSZpOEo/CCSDDA45B/R28ZBdWQ43jPdyi
	 D1iNmpCoaXsfTFXeqa++aE4zMRae0M502fKIuZo/A8sozSqQDckdlocAK2OIMhB3Xdh+Y
	 cOJ4234tLkI2gZx6MT+xbV7+NSVYX5ug3BzUD1GO7/PwkNNm8yDkkkNaM8mlht5WxUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770491;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=QB5KiwDNNkn5Qgz730ux5l5XgDtMYqyxVUqiIaZr/mM=;
	b=0G3TdbSSRzmh43CyzrydsQYEKmxTlni3my1AbOhB6ODvzBkUQW2OrXZd1dC4scYTl5Sz
	 XIKAUEG+7HnsEjTjdgZWXI1KyAdOOfx1lL2261oPSqNrUIO1f+I7+yDW6IrntDNE5Rgam
	 w740NvKtE/KOn2749cp41eokXOZZwrsAOLuTNUx8o1pM8+4MUHckss0qjRwzE0ZAqri2O
	 hhDCYmSMXltpPbXOOmvnX+mpdjv5HpVlejLFO6GYKrfF9y1Lp83qHRC91B5fNgDBQhVlG
	 RZl3b0ITEljaI95iNVa6tYSNeVD2my098S+VBb5YDA53RHbw0QmJJHoqZxRE/8U+UBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=MCdVNHX9;
	arc=none smtp.remote-ip=136.175.108.128
Received: from mail-108-mta128.mxroute.com (mail-108-mta128.mxroute.com [136.175.108.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1850B606A31F
	for <linux-kselftest@vger.kernel.org>; Fri,  1 Jan 2027 02:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1850B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=MCdVNHX9
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta128.mxroute.com (ZoneMTA) with ESMTPSA id 1a2cf13568d000b42b.01e
 for <linux-kselftest@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 01 Jan 2027 02:28:00 +0000
X-Zone-Loop: 8f9acfbfc10197677fe389043c3608fcee48c8f615fc
Received: by filter007.mxroute.com (Postfix) id 4k0nlz5fb1zWZgt;
	Fri, 01 Jan 2027 02:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=QB5KiwDNNkn5Qgz730ux5l5XgDtMYqyxVUqiIaZr/mM=; b=MCdVNH
	X9X9Ub9Fa2p3lgglZA1cz6rZ38iEegrWvBKuBLLSJL5//UKojQW2+MKzd9TImTFQEbGjWkrIDLEK/
	N/JZrtY9C8d4VO+4YyfVJoR5lGQ2bqEQ+WfDJ45yBiIUkGB5v6eRPVle8g1k4cTRNrMgmMRXi/NN0
	OsEZ1qNGdRLa6KdPOZt7fEPojXsWroMJNxv4Rkq83gcGrVZrYBoDdqD4rq7hEsVpiYKBiBjWnxc1k
	3TSJpP8VLp78ClQR7F7ooWT2E1qP6P1AWXc8hcsctdFlpnidjD9jJFbC4n/2DihwWE3IkECtM2GW+
	zDUlIyyTY/4QnNib9hQpGcsSgZyg==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xjSN3-00000000AQC-3LT0;
	Fri, 01 Jan 2027 03:27:57 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 2/4] selftests: net: udpgro: do not attach an XDP program
Date: Fri,  1 Jan 2027 03:27:43 +0100
Message-ID: <20270101022745.2684701-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179871382184.2435140.926432096527393434@kernel.org>
References: <20261228224107.3297441-1-valentin@devling.xyz> <20261228224107.3297441-3-valentin@devling.xyz> <179871382184.2435140.926432096527393434@kernel.org>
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
X-Authenticated-Id: valentin@devling.xyz

On Thu, 31 Dec 2026 10:43:41 +0000, netdev-bot+sashiko@kernel.org wrote:
> Should udpgro_bench.sh get the same conversion?

Hi all,

Yes, I'd do that separately. -G only sets UDP_GRO on the socket.
udpgro_bench.sh has no tc rewrite or tunnel packet counts.

> This isn't a bug in the code, but could the message say that this patch
> restores lost test coverage?

Yes, thanks! I'll add that and the Fixes tag [1]. When I traced
udpgro_frglist.sh, neither TCP nor UDP hit skb_gro_receive_list()
until I enabled GRO. In udpgro_fwd.sh, "UDP fwd perf" now takes
__netif_rx() instead of veth's NAPI poll.

Both scripts check ethtool settings and passed with KASAN.
udpgro_frglist.sh catches sender failures too.

Neither checks for merges. I'd try DNAT in "UDP GRO fwd perf"
to avoid matching the local socket. In udpgro_frglist.sh the tc
rewrite breaks completed checksums. I'd use checksum-neutral
addresses there and check tc and receiver failures separately.

[1] https://lore.kernel.org/bpf/20261230013203.40668-1-valentin@devling.xyz/

Valentin
