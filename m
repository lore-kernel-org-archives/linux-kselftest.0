Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112466;
	b=WIgN28Ooo3gBkke5BbD4e7soC+/JgtyD0BYAmPAwrN3l41kV64e4ozH4TITL3NDEkZIB
	 nStinEimEljwms0r1s1Glqs4G3hhnpOLwCbLlQ9xL590taRb/h0rS7FJfuqHTSs4jaZuj
	 nbOjz98J0DNkAB3bOXi7j9h0esIj/hFZ3lIqxdyNy2fyR89tqhEkBLz4L2ufSPvw8q4PG
	 C+iFSmzEdZFuOAEFmshCyBp7TQKM3n/CLoAFMwfdl5KqYiQkIDS2AS/TIuKOFdRGe0esi
	 ouutQocxe4ZBlzLHOVJmnytqyaGY1r4S2nCguOqozRka5P3A4O6rmXuVLaBjEj57ytQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QDo5bmVjrx5T4JYHn3njKayNWyHCugalvbiIwYBUuwI=;
	b=t9KhfBQx1nICFDd5h6T9EUFKxAHo08Lni1nOhOwjQjDMzI5nXaTXJyjzw6H/U0cCYwlD
	 EmmvQoo9G96MxDYi13gym4fSNErPwnuBYCr3NMIlweOaeApwI6R6nSkNcBvHUC+TiUb1E
	 VBkoLdssq1BHKibC9vtAuwO7mcaG0bSl21bxUhXd1fNesHGJ2aj4MbIM1q279Jt2MSbhg
	 ZCnKBRGAcv2XASCfurgSPyVatE3u10l57hB6SusoYCNAQCaxUQ89c0gA111gKlcw2o++6
	 a99sfOvzDbz+WDXwfZvwOaOW+PnTjRMDkxzDYO2q7Gx+Z01mNoprt0XgoLYiGBAw1xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6vRu5w+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE514606A31A;
	Tue,  1 Dec 2026 08:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6vRu5w+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 088911F000C1;
	Tue,  1 Dec 2026 08:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796112465;
	bh=QDo5bmVjrx5T4JYHn3njKayNWyHCugalvbiIwYBUuwI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=R6vRu5w+uKQBQvTaOdtunbtLDQsiekrZ6Iub+Pzq/PjE7ExIpAcAufDwhlfjrLSMQ
	 pC0bPelRKDJr6lCRmX352Xdfc/KAUZEK1A1QET6w3vy6F3FLodKueIhxJM2HhxWoVV
	 p2LG78Db5v1z3hw9EJhL/OcNu5taqqc2qwV/YRpBxYZxq3LQJUfNEi+KJwCgYC8/FZ
	 OfYgr38ERNzMoAk3U0uXxWS+MabG6ms80/hWWzZLI8pU8HT3aHetEztxBh4izhsa2Q
	 ZgBuN3cEbu3je0Fy6YoMDKFxs/8R7nf46SxS+asxI4JGuXZVD98b+lFT3deNBZ8hrQ
	 qaqS3jH60ZwAQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Stanislav Fomichev <sdf.kernel@gmail.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, edumazet@kernel.org,
 shuah@kernel.org, sdf@fomichev.me, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v2 0/4] selftests: replace iperf with kperf and
 add RR
In-Reply-To: <20261130174609.314114-1-sdf.kernel@gmail.com>
References: <20261130174609.314114-1-sdf.kernel@gmail.com>
Date: Tue, 01 Dec 2026 09:07:42 +0100
Message-ID: <87bj75zanl.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Stanislav Fomichev <sdf.kernel@gmail.com> writes:

> From: Stanislav Fomichev <sdf@fomichev.me>
>
> Recently added iperf throughput runs (918696-924166) have not been stable:
>
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":99.60508=
305201279}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":90.65816=
851430006}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.02795=
621872379}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":98.78863=
365714747}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.3815=
7195808748}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":93.64137=
239021106}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":101.7357=
8035463773}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":78.15304=
223077422}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.7953=
6587818043}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":91.48843=
017237692}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":75.27885=
187718259}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.5323=
033205535}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.04284=
599832805}


Nice getting RR stats in! Curious; the kperf copy runs, are they as
stable as the devmem runs now?

For the series:
Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
