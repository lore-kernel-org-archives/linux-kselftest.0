Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619540;
	b=w1AFmfpV4b7AL7EFY05DbgBjI/LNwu8o+QpJBWx27KjOKic0yn1ZnWxfmI2zg1PmWk1L
	 P0R5FQnXgK77XTOQ2+nAC78jSD9Po5aiYywOMvnFp1JI1zz5OFm5AQA3pVq7z+FRdqgip
	 T+VIxH2te0s4EDl98TVttyiERfP+MjIWtlG/BhydOqxpsHmnm+JzozvDKqBoI/fHJpnmL
	 aEu/9hHPm+C1aonXaxxNVN0rszJC/Ehf4cJZn0YLANOrQu1VgFTWLrykYhY2tjNqFIDjb
	 uXK0Cola7+LfWQ0gcam3Y5161eDQ1EpYgYV/V2Fdg+k9dKTWPBXAKqKSG8XuBjgMWQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DBGTTUxiG2MDdvNzNpPZprFCLWez97KnvIUZPAyak8s=;
	b=KrVwqogNt/H7KL5Mnw1TcMB+GslWH7WrxNijb/IF47tu4xC1Hi0RgZyaqvX4/hhOEK+R
	 cbzEBeUtM7kalQE1oevDOnWuchlhhBKqL5cmRTYwlJF2FJ2eCyEPEqMzLMN96BMUftmgz
	 nRM12rRth/gImtq1TMenZopNFmrLRAum9qQxDeVr24wPn1r4Dq7h64cslo+PFvS9Olq18
	 +tVlulsJz3FyXBo2FaCDjKaxpsqciHTqMCuHLLl9ZY3R/WWSL7nxG45R430YlYBFDJrtK
	 X3nsn0+EgfZPeBO5aTD7mTjwAcYnNddvTKa1i+NECfAVkQdfdLd3JQxWIMtv0oosDgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=l69bWIfm;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81AA606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 18:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81AA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=l69bWIfm
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c521de65d01so380054066b.1
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 10:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797619538; x=1798224338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DBGTTUxiG2MDdvNzNpPZprFCLWez97KnvIUZPAyak8s=;
        b=l69bWIfmFjo+4TdzrUAs3h0U9hZFPslauf6x6yapOKOP0nBYt25y+s327hFvQY/8so
         QhAaokWY7B1cQMIJDZMwHRkVO9SmniRpq0ooFcOuKXvnJR63l/i9pWhmDGiQXsRrHFwf
         fLh/hFDLm6lQqzbVV4wh4yKzf1uQLGOE2ustcvJ6E0nN17Dz2gIXHgGd0sSp58KEAZwR
         h2T9qoX02uXVBGz7n8sMl78xMP/mw7lNYmXFsOLyfh5du/vsGC+HBHbIfKSS7D/t+t5e
         pLzHraUlM6T/Ax/au+DOi69Bs++LqxzaHKFCzi72GVb8k8z+Gxa3BvrGgyKX+g6bmmtl
         cd4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619538; x=1798224338;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBGTTUxiG2MDdvNzNpPZprFCLWez97KnvIUZPAyak8s=;
        b=S+6HHG9KnrefUZPZlKSocywZNox6LhZeGizkTgfvbtYMapvcXivGUChObTi2DsJ/3w
         1Ixd/GCmqHv3g3W5lyR+j8zUOWVram7XxuKfYzgUP0gdyU1Y7D24S7zNC3SPi7kKw25X
         Gp3RFktZRpAv0k9YlHEfLhPgXwrUIFyT+Vo3c/MhEY6NT2aY1YjEuZsGHK09P6QnXv0c
         m0gsV3jW6S35poENCxZQX28SE7x1BKg95PTnv80h2pUPxu7RjEu6PFGrkb8YUOU4CzSs
         pBA5AzdWAJc+RQViOo9BD2+nMGqT7PVV534iO43EqS2QVho49AMWFJjmSHCaGGAGYlcP
         sTpg==
X-Forwarded-Encrypted: i=1; AL+hErECzVK5vYFInbIi0k4WJyMSxt8DelGq9pQhHKVnWVf0Ud3sp0gIXSP6z+SQRPXca0Q2zfQKL7n9l+EzuRErgcg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUvxgm9S5RLWSP7q7a0d7jgA1Nke4YAyLsiTA6T1ecu91QB5i1
	jN173h3HmfwE2cntRMSRY/QgnEO8mq7zWvPGTTwsJ9Ou0ip9+1clXxwMaKZ4pH8TTg==
X-Gm-Gg: AZFdTZd1lqbmJJdENOG/bIIzaDgu0KMJ8+KZMEoRLF4bpiLy8kpo0PlKbCweREqQkB8
	Vl/azULoB7P3SKqO2lawdAZ1lD774SwBQX0DVx6DA9SsZ0rmMWE7qNaL/93Ll2UmpL7pMaq1Onq
	kX8MNBFwt3lDPDlk6Odus4l8oVADfQMLSKi7yY4TIBJ1F7smC2G6JMTIrt8S1aiE31JJnnmEPSF
	u27VGB4d0g0lmoX+4cK232Yc0VrGS1YP9K3u0xFMMQZQNziybRda/77iPInucVGA39ppx9xmVhS
	yeD69lkTgmmsMTuvPkKWLhAS6H3eYeeNKFwKB8D2IcpItYn/zJG2fDxNZ9FqMfE8kdm8pEbrqaj
	VK370aOhL0f73Gv5GcJvM6uufOy+s4JByMHBBPYd4lwkOi9r0Uf6pZFTFe5SvkAnabJQMfGy5UH
	Kkt+XjLIIT55ge6lIhkQKPqQfanlRlbR83/VBMR8rPIgjIRnDquzIFF7xGbs6lKMyJTzvUuMdT0
	0l71z+KObatJh0mhuO9JmNTa5vWN58Sr2QDgqDjBCMsEUZLVP6uCskjhJMDBvb+Yp/Qhnk35l4G
	Tu7TPJaxufJybT1YdWqDTqQsEw+aJxa3QzvCdOVF/HXIjtG5MvOwnrahINTFLF1Jwv7+8kfAhqX
	FrdnoPedOUlb/u7v+uKP17O1xPtSNnczx4IrFF3um/QonSyXEsBlTNVMM+h7pJO6NHjNuBLV5cc
	RDxdy1zgH2Y7cPFDCWWFwoG1RW9l8i35aLLi7sN4HoQxojBLm/yDgAEnLjr3hDbSIZQ2BqdnQnL
	XfZ0fTiJ2tdMt2U/LM0DyooAV8ScW/zwjeaZnciT6wQmTHd6uU55S9uGdOVZP4tW4q3ClNaIwdP
	kQcI2sqGohcNrrWktkucgHYQfKb8ghUn7Ns=
X-Received: by 2002:a17:907:7291:b0:c51:c6e1:3cf4 with SMTP id a640c23a62f3a-c56a326ffecmr496526766b.6.1797619538112;
        Fri, 18 Dec 2026 10:45:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599117b734sm15305866b.34.2026.12.18.10.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:45:37 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: bpf@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	posk@google.com,
	dsahern@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 0/3] bpf: lwt: fix IPIP and forwarded tunnel GSO in bpf_lwt_push_encap()
Date: Fri, 18 Dec 2026 19:45:28 +0100
Message-ID: <20261218184532.1340667-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

An lwt xmit program that pushes an IPv4 header over a TCP GSO packet
loses the packet in two cases:

1/3: the outer protocol IPPROTO_IPIP is refused with -EPROTONOSUPPORT,
since handle_gso_encap() matches IPPROTO_IP (0) instead.

2/3: on a forwarded packet that is a GSO IPIP or SIT packet already,
bpf_lwt_push_ip_encap() moves the inner transport header off the
innermost TCP header onto the middle IPv4 header, and
qdisc_pkt_len_segs_init() drops the packet as SKB_DROP_REASON_SKB_BAD_GSO
when that header's source address is below 80.0.0.0.

3/3 adds both cases to the lwt_ip_encap selftest. test_progs -t
lwt_ip_encap under QEMU: on bpf-next/master lwt_ip_encap_ipip/egress and
lwt_ip_encap_tunnel fail (1448 and 1428 of 5000 bytes received), with 1/3
only the tunnel case fails, with 1/3 and 2/3 all lwt_ip_encap tests pass.

Both go back to the commit that added GSO support to
bpf_lwt_push_encap(); as neither case has ever worked, they are sent
for bpf-next without Fixes: tags. 1/3 was found by the Sashiko review
of another series of mine, 2/3 while testing GSO of forwarded tunnel
packets.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  bpf: lwt: accept IPIP encapsulation of GSO packets
  bpf: lwt: keep the inner transport header of an encapsulated packet
  selftests/bpf: lwt_ip_encap: cover IPIP and a forwarded tunnel packet

 net/core/lwt_bpf.c                            |  15 ++-
 .../selftests/bpf/prog_tests/lwt_ip_encap.c   | 102 +++++++++++++++---
 .../selftests/bpf/progs/test_lwt_ip_encap.c   |  33 ++++++
 3 files changed, 133 insertions(+), 17 deletions(-)


base-commit: 769a1630fc9746702aacac6c5aed1c7e51529be0
-- 
2.53.0

