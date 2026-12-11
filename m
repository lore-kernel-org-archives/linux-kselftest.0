Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961424;
	b=yFudTjJPmKUZCT2n2kvt5Cq0k5KD1XwwfXtM2KvWgselGZRv/QI4o4PouVxLHD6kIWWR
	 I2z56zVp6zfz20doEzF7sBMs/n9WzlpjZAtHVePCKOR3wnlIVCcl1ONzvFYOnyYI15J6t
	 91PCmcS3Ky2pTetmmm31sspnPY0hYFtRlYO8fLMzE/BQ2RVNArBAzCRLICA2ki2pCSZ7R
	 van1wtfLGzdJOvvVqJZY2oslmzm/AlwQrIM2hK+VJTo0e+u207WH/o4HN4LzsrlTUtCwI
	 aBVDH7ZpQvW8daHmbGkSjaobsC6I4GzMbnLP0HB1mp1siaVz2xW66vcUrAOv+6TqIcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=XM/20Wh8MfsqhCPPeBgChkh+W22z8qOQx7yeBZVPZ9Q=;
	b=koUgkyM5yuu+f01U1X7+kj2RjVVf+W6+1UZJcmp3KMeQF2Jtua9DuEjm4Wa0LkknfcSq
	 AlQB84KCFfzfpa5H/SsnT2NLlOIiQZBhXpc6JSQFj8dBgeAPIEnVBOPo4p8d42PyCpBYU
	 /YnJ+NLjqoj+T/HMeuc6YH9+xojZNs9xpnA/KiK8Ut6D1aQEP/TVZokm8W7cmiM3qPT1p
	 O4j8u28YrltCzFUadlxbxDqQlg+LECJI4ZVVSakVuSR8cydy2MwbFMW5k2kcDKFJXCBaN
	 qMOOgUHS+R2np6bZSfmL5C1VZD6dAIo6Cg2dM1GzXgnKj/kVFoIWDYgM1cEdFM43V2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXaLQhV+;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972C7606A335
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 03:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 972C7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXaLQhV+
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso272465e87.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 19:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961422; x=1797566222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XM/20Wh8MfsqhCPPeBgChkh+W22z8qOQx7yeBZVPZ9Q=;
        b=yXaLQhV+G2c4sw1TNZEcuAtY58AyR0StXQ5DPdjQIt1hxPTKMzmT9tRQx9oJ8rcpyJ
         dnIw4FQXAsGibw30OLA1ukpJaZw4c1axr7ZC6aAFoJbE1JVksL4cKex4qSIryfj8OJb2
         fWbgUBmZmygB6XO8QHNsqDf7BxNuwdqUAAw6LjEWQD4B/uRS8tYX7Kq8EhKBkyP06Eek
         DN70nvCZhCjDZckSOuCZkoPwhrthtrH7Zg+OfOGFXvzN+mdUF11tCxpEr9pRelPMnBMG
         fSGBMP6+Orm0OKChUSkk1xwt4EkS74rvE4CdeAG0/2NEm+bS1N/0JxFO2ohMhc3goeJO
         lpzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961422; x=1797566222;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XM/20Wh8MfsqhCPPeBgChkh+W22z8qOQx7yeBZVPZ9Q=;
        b=lHWewrr/WzkCAF6oNLjl1Hl5qdWZYKRyqkyzdrIlnRV7ANSyLb39/fTvEkKyV4EVzl
         kbj2aOQ5zu4AWIJKEXKp95paEx5Xs/huir9Ee10CC+bAEmoorLyxm+XnHT8F1W7lLaMr
         tirdyZeehmkwGB/pPtDEa1++nJAIWCNjG34U3G1seayKdJTjxZyhBCUFOv5U5OkrcdVL
         fo5i7IcFvXf6RJjN7K6GG32VeX9VBA9BrKIfanIdAj7i+GqkwPN8sodrB4Mo1AQ7drYD
         kdKmm1292U6ZCPcWOUo9EznClk0pLs72jfETbXgs7D5vLrcmn76U6kr8c0hyEpFs6zi9
         /BJA==
X-Forwarded-Encrypted: i=1; AL+hErHoRGVT3p2wKpKKlsTV50ANQSRkFsGpJwkt5RTCPPjEBoJKwNxR3M7P3gP+31QoCkfWpzq5ZitxlnXCjhQ0XvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGb3kWmh2iVdUvpCrLy131c5ESy2OcZmRf/UMUWJNxYu+/6HGzR
	u6GFq+M9XnxM1UwWrpeDvsoM/HwGOhmws0vqXK6MpDPw/AKBKr8kd4so
X-Gm-Gg: AZFdTZfRPKh+bpXJkFnz6SQz+A0DevGgM9AWdVRRgI6gjkY2rwZ1Eq7cTk8vB5wKktT
	6ffUrK4rL6ekABC2KH1Am4q7EE1s/hcYWnwLiFx+EjYasZQGJBMkWt8D0/NobJ0+Nsg7nImSPTB
	3w+Vt3T2SLcPzfPLZfe5RpS3ANmQEesnNr5OqVG4C4edtlhW+k0ajXO3US/c2a6URIHVdANXePd
	rzUtKIZzg0Kq3kaUMcgvLKa1WYsClPPZK1OlsH/aVrkz3yiRSdz9wV/mr1vRRNjGXAwD7NC5AfF
	qB6GbIqmoTInADw8ypCJC/Jrxc54t/wYfbp8dl2Fr5Ie6FK4EYbNLZxzX//b5MHQ/zF5vvsvfGs
	CtpPZsqtEWgDATTZBj/E4P9dz4iB8mgjkV0B/gfRKOrM3d+vd78xtdwNDKJjtWBCK5uk7UL+00+
	atnvVtZaea0WRqktOZOBCOHu3+V14eHXbrfSi2DFDSt+XmlKPlZKquxwPL0jChHK+tcSYWXImtu
	83hlGumTAONHcqh/5gOxFaL3qlH64mgrXLoK8T4qFAALJEQrcV7wFngyaUJ7ZhxCkfE+A4H2oUh
	AVV4ORNKrGQJzW0GRlIME01kwYeeCMtEi8s3KE3C6LsTOg2jRMDOdG167qeeMI+10jbFriNmbw=
	=
X-Received: by 2002:a05:6512:6d0:b0:5c3:a142:baac with SMTP id 2adb3069b0e04-5c505569c88mr270163e87.55.1796961421690;
        Thu, 10 Dec 2026 19:57:01 -0800 (PST)
Received: from dau-home-pc.. ([212.35.185.226])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a66c9bsm266900e87.79.2026.12.10.19.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:56:59 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: Matthias May <matthias.may@westermo.com>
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
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v9 5/5] selftests: net: extend l2_tos_ttl_inherit to cover ERSPAN and keyed ip6gretap
Date: Fri, 11 Dec 2026 06:56:52 +0300
Message-ID: <20261211035653.666630-1-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <3d4721de-96a1-4f61-b06c-192059f4009a@westermo.com>
References: <20261208033824.215908-1-littlesmilingcloud@gmail.com> <20261208033824.215908-6-littlesmilingcloud@gmail.com> <3d4721de-96a1-4f61-b06c-192059f4009a@westermo.com>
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

Thanks for the revised test and for pointing out the ARP case.
I'll rework patch 5/5 using your version as the starting point,
keeping the changes smaller and retaining the ERSPAN COS checks.

> I did not expect a failure when sending "other" frames in IPv6 as outer
> with fixed values.

I checked ARP through native ip6erspan in a VM on net-next
d61ae230f2f0 and on the same base with the full v9 series. I configured
a fixed traffic class of 0xb8 and hop limit of 37, leaving encaplimit
at its default of 4.

Capturing on the receiving underlay veth gave the following outer
IPv6 fields. Each pair is traffic class / hop limit.

                              Base          With v9
  ERSPAN v1, ARP              0x00 / 37     0x00 / 37
  ERSPAN v1, ARP + VLAN       0x00 / 37     0x00 / 37
  ERSPAN v2, ARP              0x00 / 37     0x00 / 37
  ERSPAN v2, ARP + VLAN       0x00 / 37     0x00 / 37

The VLAN cases used a single 802.1Q tag with VID 100. Untagged IPv4
Echo Requests through the same tunnels provided a control and had
the configured 0xb8 / 37 on both kernels, for both ERSPAN versions.
I verified the captured fields with tshark and directly from the
outer IPv6 header bytes.

So the fixed traffic class is already lost for ARP on the base
kernel, while the fixed hop limit is honored. The v9 series
preserves that behavior.

This agrees with the non-IP path in ip6erspan_tunnel_xmit():
dsfield starts at zero, and the default branch only copies the
flow template into fl6. ip6_tnl_xmit() then uses dsfield to build
the outer IPv6 header.

I already have this issue in my list of findings. I'll follow up
with a separate fix in the future.

Thanks,
Anton Danilov
