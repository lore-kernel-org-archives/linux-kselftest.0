Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327510;
	b=KG+QMJoS0nyJhaA1vX6FwsQvmPLzFIEMtSFlWOz5W5pVBNBu9d8deQ6cyFf+wusJyMEp
	 iTvErMTIEhe7xaEmpk+3q22YUBFEVyyojiNqxWl9454ja6s6SL0/iRmVjdmTyZL0UKkLn
	 xVkTwyvO9b9afqYYDP/7/pnit4cZAnkfL6gyUEXd4fjpV0KDuGpGnX00zfPEmQKoHAAjM
	 x3Pg7mzZAT92ht56Ny6jUQbu/FilgvD0mCunsbyGfavDofTOwcwbaBVC41Ye7POSMLNWy
	 zK8sUZBULyOVkC+0FxCTAwRpyKZ3ksi+FhE8uDKIeiau7YA7jHLEghAHonyDk/ZtAxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327510;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WxeVNkrxnvhXUidr+dwHd/UEiTgX3ZwXlaERYXKLwoo=;
	b=4uy7OIUp5MqDV29aSUoPfPNgphVhJO5zPFmQ01+48PW7cP3wk7ATDiAZvWfnfmuQnAJS
	 2y2yjigOrv+97GceVEhe31wMa63CEIbpDnp/nIf0sMP6OYCfq2zn/86QNwge+QRDUoZfp
	 dyFfTUbDSWcfTewG89UMT0puQBz1z3aNxDKJNj6p6DRQp8fW+OPf28utRZIhFRuKSGAA6
	 ZgorFloYfdY1eKd6tBgiX5UqBMix/JdcJ4aElxmsRI0tYwHGINw/ufCL4dBw5EX33u0Yx
	 WWu+1Mb5G5mx+Xkach6sXgJHduWsysXycwwiIFwDRDk1Ls74RDEzmhfDoclFKIS200Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K80UQ5D4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6E3606A32E;
	Tue, 15 Dec 2026 09:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K80UQ5D4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5AE31F01564;
	Tue, 15 Dec 2026 09:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797327510;
	bh=WxeVNkrxnvhXUidr+dwHd/UEiTgX3ZwXlaERYXKLwoo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=K80UQ5D43Kggskvnt8ezaqKeW3dCoS8ycVCTH+K5ivgojadAg9VDkCYo2VMY+qHGf
	 LwvzRMDytn7D7ccPWa+UnaY+K3LOLRnt7ZhmizCRusGLD6h+r2CBuzsTnf3kvbK9Rb
	 Nu6bAYRO34QV7Vm0/UxD3iGyAwxBABOTSZvPsx5lQeU/IutZl/wvzkj5POmJFZr+Vm
	 T5BmXBPSCcuqUR7KLBdKGH7zU1yW5WDa5c5Luzq8izGQz4gTYO0pDL9bqpxyNwrxc+
	 9ZexCoJv6g/POpq++nOeUCN2mk+94pyFaBjpcrplpiUETnpocOuhijcnxzBXXz5Paj
	 UuV2Jlux5W6gQ==
Message-ID: <ce58ccb6-e173-4f3c-9075-808f887f061a@kernel.org>
Date: Tue, 15 Dec 2026 10:38:23 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net v6] tls: charge decrypted records held on rx_list to
 the socket
Content-Language: fr
To: Dickson Wu <dickson.wu@certik.com>
Cc: netdev@vger.kernel.org, John Fastabend <john.fastabend@gmail.com>,
 Jakub Kicinski <kuba@kernel.org>, Sabrina Dubroca <sd@queasysnail.net>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Neal Cardwell <ncardwell@google.com>,
 Kuniyuki Iwashima <kuniyu@google.com>, Vakul Garg <vakul.garg@nxp.com>,
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
References: <20261215-tls-peek-rmem-v6-1-7fa5151a02c1@certik.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261215-tls-peek-rmem-v6-1-7fa5151a02c1@certik.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Dickson Wu,

On 15/12/2026 03:41, Dickson Wu via B4 Relay wrote:

> MSG_PEEK can leave decrypted records on rx_list after TLS has consumed
> their encrypted TCP skbs. The cleartext skbs have no socket owner, so the
> memory they hold is not charged to the socket, the TCP memory counters or
> the reader's memcg. A single peek with a large length keeps decrypting and
> pinning records while TCP reopens the window for more, which can drive a
> global OOM that kills processes in other cgroups.

(...)

> Changes in v6:
> - Address Sashiko's five findings on v4.
> - selftests: raise the requested SO_RCVBUF to 262144, size the seed
>   from the effective buffer and bound nonblocking setup sends.
> - selftests: wait for a fresh zero-window probe reply after backoff
>   two, then poll up to 500 ms for an open window or new ACKed data.
>   This avoids the debug-kernel timing failure reported by Matthieu Baerts.

It looks like there are still some issues:

  #  RUN           global.tls_peek_blocking_window ...
  # tls.c:1148:tls_peek_blocking_window:peek=1507328 elapsed=121 rmem=2099350 rcvbuf=2097152 wnd=0 ns=968705
  # tls.c:1154:tls_peek_blocking_window:Expected get_rmem(_metadata, cfd) (2099350) < (__u32)rcvbuf (2097152)
  # tls_peek_blocking_window: Test failed
  #          FAIL  global.tls_peek_blocking_window
not ok 1 global.tls_peek_blocking_window

https://netdev-ctrl.bots.linux.dev/logs/vmksft/net-dbg/results/955249/16-tls/

pw-bot: cr

Cheers,
Matt
