Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701248;
	b=MBbhwceW5vV3ERK3xudbpCzbDgfZKc11TK0ryzxi0YIefvY6SUcdMvabmnbfnOiSzcJ4
	 57JedxVLz/QCY2Boh0+1FuIklfM6fD3y6DZ4hrvRE5Yg3owemZWuRlkt3ng7ng8cyyvkr
	 BgB1hQbiB7Ly0wWE1/wTzKne4qx7pL3C0azd5UzUgih//8qmelhmcGIMxA2pWOxaLZqZ7
	 YAXwpKMV4aJXnkbPTtrAUI1LsyCPeVMZzmseJpuiNxJ/I0ofVj2wIObWsG3xUBWB77bBE
	 7j4nge4stR/brMUlTbpndx+xH3cUHcJMccBucZV59MGaDmcEd96/7J+w4M+DJvo9ZZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=wY7S9+MhH9XVij9gjowgXWarjAoXw/hACnnTyp/o0+M=;
	b=rI7KW9Q60s42EpGkfWcRwmKKE0YvHSEB4wu5acTA5zI/VmrqlS43L0/rA8iYW3B1RCie
	 npOdUWyhduqu/fkHPLs0yn32TihV3JGfODRvOiCUOmlcsSBjKMOT9sucYs0IbNEfz0UUA
	 90BPgVdAbtm9wTvnYxoU8tjebjq9m+vkRaaxtTmAAW2pM/rXkhX8gKMecbnxEkxWNIEr+
	 HFN01ri8I0RC2T7EYt6fx+5nK87TaXXFR+pyRk6RAxGkosjTTUrpY84BwJpVswJ4f3Lfe
	 vF71jl1RRS912LtgyBJ5J7fDysBsqJz0rw4MRCaXPZfgeGjgL70KrrnOLOydhzW3t0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plRCHjoC;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFF0606A335
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 03:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CFF0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plRCHjoC
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so5057562a12.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 19:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701247; x=1797306047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wY7S9+MhH9XVij9gjowgXWarjAoXw/hACnnTyp/o0+M=;
        b=plRCHjoCcV+mr2UvDNYVwdsyIRrzxRQ67PDeL6JovQiL98N1tp9tAAQj2yOo3BTuUY
         PN5YFSgSOTs9EtZkuCB+x2EJITtG/EaTaFsdNlPD4YxKGyi2oLr+40FsEZvSepE9YQx/
         pBcHm3PNnr6cUonM1qaoeLPPp8RCZ1DWzWd9IQ5c/pGLE4OzOwLHCbtzcWvndPBy/HtO
         COAFFEEtZpFIiIijiLQABMaJYs1xaog+2+A8ZJkBdqWFkVDJ/0ID2flAAcrtRTF1pRSO
         uprIye2m0XH1BlqU01PHWtIEhcI3WBY1JahBk1kbetgmghPMtQNLSI5m94w83f9Ecx+V
         95Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701247; x=1797306047;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wY7S9+MhH9XVij9gjowgXWarjAoXw/hACnnTyp/o0+M=;
        b=JLOl6y9InLV/pnuThtgEG8nvExlB/NCBkZmn2SMNWMvjqoO7ume1/YZGzTytUH6NKm
         AYjk+8uPzH4nEjSomVnWzhCMcQOZ6jmso3Zb1fcSJ25+N4sYfhfTrjjXfpzSZEeP/R+c
         aWuk1W/K/puKKzlCHMRQTpvGpEZ8FnlKVwFAvX2lRCGQJm4DMk05agN0QC1yIN3Y3Xw7
         UhyoibExdmRZijrIzs2Gp19+qVs29Xlzx5/F+GfHvD1fxR3rVgnuf/HTDoxraVPMLYlJ
         pEsLZQTGBGgBYBtX+fG374iPKJBjWwHq/MS6v+XF6g3rcgh0e8oJTqaaQWPM6FaUlzAP
         OQ7Q==
X-Forwarded-Encrypted: i=1; AL+hErHltTzf9xtCPxfEYaFXZK8JqECifaBdDu/VElQu6pvOL1A7GfCkI+4MiRUcKn/BKyZizAs1cuCEVePWvjT5CDI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKGd+d/Awi43Y64KrbIKs98Tge/zUbWe3e0IVK+4X4taha+1ew
	G2KO5xIHJn48jQCKK0TTrLtgjUQDXNOrFDjA039Oka7Y0Nq/OnVGF5CG
X-Gm-Gg: AZFdTZdNHU8HFU6kLWq9gj4sCe3CSZqx3lT8N7mdYpIjkumwNbZpbg4KDXTqaadERMh
	QPRLjXFcUtpFF7SYh9k3cuZNfClgCzHcehWqhibeF6MdYEWcHMPBOBAhEOr2y20gzIitARe87wv
	FL1dqqQYQF7V2hjTGrAoqZCDCaGY3x+ytI6Tq785P/WjztfAFfvFtcUEJCQa45yjMxJc4/8D3Y3
	vQ2s3WLM7/r08y7VtEAVCH17V4yiX708BsryeTXv1c/LnkNFuTqdWcm0ytSkpAVNH64Yp9GihU8
	Zvm1BbSsJXXKWXPjCpMmVIFaRaWwVTEklgWHL+q165pfMK17/AOryv63fk3BACxNdseLxqN4wn4
	OZdDaaMlH6KeKvSmncGVNJZfr9UdO8MV2PqLp2gX+DUPISqmWPETl4ZXuh60ATQK8dqU2hWP+x1
	F9v3gxrU2DdwVE5Rxd9s/Yn4tTz8nXIdf4l3+82rjjNkyH/zDtjBnw8FhiTQGDZgtwjL5rTQ2gg
	oyZBVhr08lp8LKvd+tfsq6P7pRy8dWbZqGenTSxcnpujW8rtfDVgbSB8jxmBU/gW1zErVyX+yjE
	joK4b659QGusFglzvSRIU8/Y7IHA+DyEY6+8y4aJrEYLhlXz0C/hTMCaL/Rwvbv5JOWC+Gue8ds
	=
X-Received: by 2002:a05:6402:5410:b0:6bc:a8dc:54d9 with SMTP id 4fb4d7f45d1cf-6bcc192c276mr6957053a12.22.1796701246664;
        Mon, 07 Dec 2026 19:40:46 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bd749898e2sm45452a12.8.2026.12.07.19.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:40:44 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	dsahern@kernel.org,
	willemb@google.com,
	idosch@nvidia.com,
	fw@strlen.de,
	u9012063@gmail.com,
	mvohra@vmware.com,
	matthias.may@westermo.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v8 4/5] ip6_gre: go by the inner protocol behind VLAN tags in ip6erspan
Date: Tue,  8 Dec 2026 06:40:09 +0300
Message-ID: <20261208034018.216108-4-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179630154270.3146.6100860750270294903@kernel.org>
References: <20261202123613.1708463-5-littlesmilingcloud@gmail.com> <179630154270.3146.6100860750270294903@kernel.org>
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

I confirmed the PMTU issue on the v8 base (3a3cf3118f1f) and
repeated the delivery-boundary check on updated net-next d61ae230f2f0
with and without the full v9 series. With native ip6erspan v1,
underlay MTU 1400 and encaplimit none, the limits were identical for
inner IPv4 (DF set) and IPv6 on both fresh kernels. These are full
inner IP packet sizes in bytes.

                       Largest delivered   First dropped
  Untagged                          1330            1331
  One 802.1Q tag                    1326            1327

The advertised MTU remained 1338 on the fresh base and v9. The earlier
v8 test also showed a difference in feedback for tagged IPv4: the
base sent no ICMPv4 Frag Needed, while v8 sent one advertising 1338.
Retrying at exactly 1338 bytes produced another Frag Needed with the
same MTU. The v9 cover and patch 4 message disclose this remaining
PMTU issue; the series does not claim to fix that advertised value.

Thanks,
Anton
