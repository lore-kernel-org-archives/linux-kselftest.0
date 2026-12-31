Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798714817;
	b=jZk4Uvo/fwqRTeSiVcDz8z/4D1SbhF0BiyLuLVUPrFIlF5V4pyywITry/g4w1wwRjwK8
	 eO9diUkRKFA9dz675irtZeTV3VxW0W8zyTnwik8aBIlD0JHtFRZwQDYVanLNwQWpVhS5y
	 ly/ZJGvh2LJMaYbBxsLAhXGLSx1s+ZhhPlpPeRJYJai0GLshzj1LAEirq/r5rZ71RRfmh
	 BhoiwUOz9rDCYBsMbfEpJRKTReY1acPNrzAVVcGyEUwBsyjr31Y3+UmOwrExIsJgKW3jv
	 wKxYYh6NwpR8FxJ9yqjkCufgZo/Fm7x8tVSAL5aZvuIrKkDbI6hmnjyVo68XUzwErdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=5mmY+LDZdxttWtnBWaWRQNaqZci6QuGtJYFOIJhi0Ns=;
	b=aGmmdp9F0p14dv2mQ4ohyAlh7MMQToObe8qXjYd/x6xMGvky0g3m+kh6Lre3AJhbBnHc
	 M76wxTUanPrDoFx5S/jNNugo38wZVks1Z3q/yGxobwcWYFpBJLUGdYiZJbWLvkvMvACar
	 5y+ETy3mw3WG4E3peIQLcFsn9wT84bUFayfAMtaXixIqxvX2OOKTam3Hgssawg13XWBqG
	 TA0qr9SGH6WaantV3u6Bo4HsaQSHevgxXkQPrBLMWJQTMHlzLGHuulQVqZ7SLdmqf0lJj
	 R8YGwv6sXKlwGQQdTV/u5CTJOWc1qvhcf3SbcWJxdinmAD+LJZ/Vp1v1OoigvgYGpwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=fail header.from=robconsol.com;
	spf=fail smtp.mailfrom=robconsol.com;
	dkim=pass header.d=robconsol-com.20260707.gappssmtp.com header.i=@robconsol-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kN8giL3G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B1A606A31F
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 11:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B1A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=robconsol.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=robconsol.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=robconsol-com.20260707.gappssmtp.com header.i=@robconsol-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kN8giL3G
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so8417229a12.0
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 03:00:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798714815; cv=none;
        d=google.com; s=arc-20260327;
        b=NNFnZ1M7MYx2tH4Mf+yXA+1+WNE1TCjAEz+xcV7gCLBD72deu63U0up7f+4cMqSziI
         vBx78AnJM14yGn2xpXndMLUCYH/hpMZL6eZDIfOqfF2cDNGGyEDOG5bK9lSAEbUlvxYo
         pIRSYXAA8Yi8W7ZMX2WAFPCL1qhbUaBfGb8XwFWPsaWh4G0qw2sL8r2mTsYO4RtowFbW
         i7h8tbpGp1CTq36qszVQ0x2/8+nl7GxCPultdIQIiu/wtQdFJ3HUISWg5UMrkUrCUVln
         DD79ltPh7nLqKKxsF13HiRHV6rwgWNcKnSVvJBqsRSFF5bH5rmzLk/9+/kU/fG3wYQ/2
         hTDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=5mmY+LDZdxttWtnBWaWRQNaqZci6QuGtJYFOIJhi0Ns=;
        fh=WqLkOlEw/LjUf/PcZA9kHfF6whmOnchS9XjaDWDA5XU=;
        b=jh5HfV1D/GO9w5/en+YUEp+pnZQtKdzCtlYcJhm48VNQZptWsZcDCgARJ8kwGENuUN
         dbu0ADsbBmRlqRmIzApEV7NA3dPVMnexW2DJSfM3GZdE+LcuF6EZMTwbnJKKe+y4ShOV
         CJZOHk5n0SyYH+1kM9cRqHWRY8swP6wXylezgDDQwC4Fb67sUhAaEUm3qIbbKxNXQjeE
         x5Kb3Hx9z1KRwS7xtERrZkbEWK+F6BS5Eg/2170XA8EZMfzir3YPs24rFDRflr+Y6mNu
         9pX0yH6yV0JxQrWxY3bL2dP8uFCQon+iq0ZY4bL14rum97QddZflKReKaCIHk5iZe8Gj
         DJDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=robconsol-com.20260707.gappssmtp.com; s=20260707; t=1798714815; x=1799319615; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5mmY+LDZdxttWtnBWaWRQNaqZci6QuGtJYFOIJhi0Ns=;
        b=kN8giL3GS1U+rdW2rcasijms3ObFZaQHnEGCPvY4Egyym9srB+2QnVU+OXF09u6h2s
         NnymAQAG56mKZZyoqlID8MsfRzwr3dzjaZ3A3ApKhhu+teIyKC1N53+3bYk4uqriZ6DJ
         RqnAKTcxWzczxIitIH19tIDFS5prCd6rCTustmS0f+xiK7x/myZqboDUnBmPRckKTU6Y
         ddtTjf/DzYrPkegjj+ThKdw10Fo/t3UbEfCF2esEkfsy38NvSS+ehBlj6cUGAZ7Ch7mP
         iT466jtDXEswIDbqjEDGCt6Y0fG/2YXGxukWv7Wzwkxu3Jq27sR3AqseEYuyyeNVg2eQ
         j2XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714815; x=1799319615;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5mmY+LDZdxttWtnBWaWRQNaqZci6QuGtJYFOIJhi0Ns=;
        b=s9JC7fm1f9AzSh4QyoSJCOOeSUDI2xxkO6n/9cK1gp1sF/u3xHs3Mq7cGMEjw/y3l9
         i3fH0Fg79PSYlqs486P7Z7h1ykuxeHJMiukB4yd8uaVdcla8rq/jbnWnD+PbzowB1+i5
         lX+9cGd6x/vRjsCnCdzm4k4ThYZ7xM4b30A8wiM8d93Xc1TDi/957k6TcKxtz4s02zPL
         hGBb2jAfCvULsHa4uAukYsUcbS/+3QxHWFZYY+BnZZu2Lxq3tpFJVNObvLBKkmP7g/Bz
         5cdx2w9iKzYxRqvGwAL7KIntpAc2w5OnX8tZWywr/BxBOSZCGggas3+NFVlgDCL1fDFO
         opog==
X-Gm-Message-State: AB4q+uHdsX0CIyfxnp+uFr1thzERWaPhF12VFZB0bqW13Iz37pRaM1TP
	lrFOKM38Db9nwaxrbPcatJKKpuYuKWibsN2krQ+NcWiZfEGwNJnDolPiOkkt991KNa4DTDRTmb6
	VMoYU8xxDhcgwhjPoOlhCBSayMiBSNfrK+vCkWlnrMQ==
X-Gm-Gg: AZFdTZdkkCCEs1jzcSeim48aQDfr8IKQriMrzgHEi7jd0YsuktaM3B9d8R7R74eqZYD
	vGl77GuXcUfBiuG/eYoHYoWYRU4fTM3RKk5bgjGnSvDfFxJxLthDHtUnR7kIf1v21dL4dh9QQ+Z
	+aXVWLCUY/QWO9ABeXXyEM8MR1Xxs+wVLewi6Ioqm0HtewnK8D7ImDrvoVwU8EXlHVlzq1R3SoE
	Y/GUGT+17bFB+0cnZ5jVmuXcngbFKfo7i1GVLF4JQQR3argjTUKPBA5j/mMxx+hDtEkNXcHs6R5
	YetQ2j//3v8l3N5wOm4kwIo/JSGYE2UsTJLAMnq3EIDmIoj+59kXyu8CD+Vboh1frir9NKCFQkv
	6i5jbsvHaog0DpUu/1TbTWKfPhvoUSkaWsOGb+89+i27g9/c1tL4QtCCKWgvZgltDmHGdVfUtxZ
	hT/dhguOH6RVwndBnsv73zv/ZPxQPt0RaNpO2yAZW+1J9fQovB
X-Received: by 2002:a05:6402:1d48:b0:6d4:5887:36c6 with SMTP id
 4fb4d7f45d1cf-6d4588757d8mr12619709a12.19.1798714814210; Thu, 31 Dec 2026
 03:00:14 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robin Van Esch <robin@robconsol.com>
Date: Thu, 31 Dec 2026 12:00:02 +0100
X-Gm-Features: Aa3M54reM39Y0JxAthoYHb9JRzgEmqtYScAFa1goeO5E6KpCJe6cOAhA1Renv1E
Message-ID: <CAJEnD3biWy2k-YrSWiC--r=XOadXQM68dKUJnXF_r8BN_mwquQ@mail.gmail.com>
Subject: [PATCH] selftests: preserve per-test logs with shared basenames
To: Shuah Khan <shuah@kernel.org>
Cc: linux-kselftest@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000008e028f0663ebeda7"

--0000000000008e028f0663ebeda7
Content-Type: text/plain; charset="UTF-8"

The installed kselftest runner can overwrite diagnostic logs when
multiple collections register tests with the same basename. The
attached patch qualifies colliding log filenames only and retains the
existing names for unique tests.

I'm attaching the reviewed patch as plain text because Gmail's web
editor altered whitespace in an inline-patch self-test. The attachment
includes the changelog, validation details, AI-assistance disclosure
and my sign-off. If inline delivery is preferred, please let me know.

Thanks,
Robin

--0000000000008e028f0663ebeda7
Content-Type: text/plain; charset="US-ASCII"; name="linux-kselftest-signed-patch.txt"
Content-Disposition: attachment; filename="linux-kselftest-signed-patch.txt"
Content-Transfer-Encoding: base64
Content-ID: <>
X-Attachment-Id: 

RnJvbTogUm9iaW4gVmFuIEVzY2ggPHJvYmluQHJvYmNvbnNvbC5jb20+ClRvOiBTaHVhaCBLaGFu
IDxzaHVhaEBrZXJuZWwub3JnPgpDYzogbGludXgta3NlbGZ0ZXN0QHZnZXIua2VybmVsLm9yZwpT
dWJqZWN0OiBbUEFUQ0hdIHNlbGZ0ZXN0czogcHJlc2VydmUgcGVyLXRlc3QgbG9ncyB3aXRoIHNo
YXJlZCBiYXNlbmFtZXMKClRoZSBpbnN0YWxsZWQgc2VsZnRlc3QgcnVubmVyIG5hbWVzIGV2ZXJ5
IGxvZyBhZnRlciB0aGUgdGVzdCBiYXNlbmFtZS4KTXVsdGlwbGUgY29sbGVjdGlvbnMgY2FuIGNv
bnRhaW4gdGVzdHMgd2l0aCB0aGUgc2FtZSBiYXNlbmFtZS4gRm9yCmV4YW1wbGUsIGZ1dGV4LCBp
bnRlbF9wc3RhdGUgYW5kIGFtZC1wc3RhdGUgYWxsIHJlZ2lzdGVyIHJ1bi5zaC4gUnVubmluZwpt
b3JlIHRoYW4gb25lIHdpdGggLXAgRElSIHRydW5jYXRlcyB0aGUgcHJldmlvdXMgY29sbGVjdGlv
bidzIGxvZywKaW5jbHVkaW5nIHRoZSBmYWlsdXJlIGRpYWdub3N0aWNzIGFic2VudCBmcm9tIHRo
ZSBvdXRlciBLVEFQIHJlc3VsdHMuCgpEZXRlY3QgZHVwbGljYXRlIGJhc2VuYW1lcyBpbiB0aGUg
ZnVsbCBpbnN0YWxsZWQgdGVzdCBsaXN0IGJlZm9yZQphcHBseWluZyBzZWxlY3Rpb24gZmlsdGVy
cy4gUXVhbGlmeSBvbmx5IHRob3NlIGxvZyBmaWxlbmFtZXMgd2l0aCB0aGUKY29sbGVjdGlvbiwg
dXNpbmcgY29sb25zIGZvciBuZXN0ZWQgY29sbGVjdGlvbiBwYXRoIHNlcGFyYXRvcnMuIFRoZQpp
bnN0YWxsZWQgbGlzdCBhbHJlYWR5IHVzZXMgYSBjb2xvbiB0byBzZXBhcmF0ZSBjb2xsZWN0aW9u
IGZyb20gYmFzZW5hbWUuClVuaXF1ZSBsb2cgZmlsZW5hbWVzIGFuZCB0aGUgc2VwYXJhdGUgbWFr
ZSBzdW1tYXJ5IHBhdGggcmVtYWluIHVuY2hhbmdlZC4KVGhpcyBhbHNvIGtlZXBzIG5hbWVzIHN0
YWJsZSB3aGVuIGEgc3Vic2V0IG9mIHRlc3RzIGlzIHNlbGVjdGVkIGxhdGVyLgoKVmVyaWZpZWQg
d2l0aCBzeW50aGV0aWMgaW5zdGFsbGVkLXJ1bm5lciBmaXh0dXJlcyB1c2luZyB0aGUgdXBzdHJl
YW0KcmVnaXN0ZXJlZCBuYW1lcywgZGFzaCBhbmQgYmFzaDogdGhlIG9sZCBydW5uZXIgbG9zdCB0
aGUgZmlyc3QgZmFpbGVkCmxvZzsgdGhlIGNoYW5nZWQgcnVubmVyIHJldGFpbmVkIGJvdGggbG9n
cywgaW5jbHVkaW5nIHN0ZG91dCBhbmQgc3RkZXJyLgpUd2VudHktZm91ciBwYWlyZWQgdGVzdHMg
Y292ZXJlZCBzZWxlY3Rpb24sIHJlcGVhdCBzZWxlY3Rpb24sIHNraXAsCm5vcm1hbCBmYWlsdXJl
cywgc3VtbWFyaWVzLCBuby1lcnJvci1vbi1mYWlsLCBkcnktcnVuLCBuZXN0ZWQgY29sbGVjdGlv
bgpuYW1lcywgYW5kIGxvZ2dpbmctb2ZmLiBLVEFQIG91dHB1dCBhbmQgZXhpdCBzdGF0dXMgd2Vy
ZSB1bmNoYW5nZWQuCgpPcGVuQUkgQ29kZXggYXNzaXN0ZWQgaW4gaWRlbnRpZnlpbmcgdGhlIGRl
ZmVjdCwgcHJlcGFyaW5nIHRoZSBzb3VyY2UKY2hhbmdlIGFuZCBjaGFuZ2Vsb2csIGFuZCBydW5u
aW5nIHRoZSBzeW50aGV0aWMgcmVncmVzc2lvbiB0ZXN0cy4gVGhlCnJlcXVlc3Qgd2FzIHRvIGlk
ZW50aWZ5IG9uZSBub24tc2VjdXJpdHkgdXNlcnNwYWNlIGRldmVsb3Blci10b29sIGRlZmVjdCwK
dmVyaWZ5IHRoZSBleGFjdCB1cHN0cmVhbSByZXZpc2lvbiBhbmQgZXhpc3Rpbmcgd29yaywgcmVw
cm9kdWNlIGl0IHNhZmVseSwKYW5kIHByZXBhcmUgdGhlIHNtYWxsZXN0IGNvcnJlY3RpdmUgY2hh
bmdlIGFuZCB0ZXN0cy4gVGhlIHN5bnRoZXRpYwpmaXh0dXJlcywgbm90IGFjdHVhbCBwc3RhdGUg
b3IgZnV0ZXgga2VybmVsIHRlc3RzLCB3ZXJlIHJ1biBsb2NhbGx5LgoKVGVzdGVkIGFnYWluc3Qg
bWFpbmxpbmUgZjY5MDM1YzgxZDc0LiBObyBmdWxsIGtlcm5lbCBidWlsZCwgYm9vdCwKbmV0d29y
ayBuYW1lc3BhY2UgZXhlY3V0aW9uIG9yIHBoeXNpY2FsIGhhcmR3YXJlIHRlc3RzIHdlcmUgcGVy
Zm9ybWVkLgoKRml4ZXM6IDlkMGI0YWQ4MmQ2MSAoImtzZWxmdGVzdC9ydW5uZXIuc2g6IGFkZCBu
ZXRucyBzdXBwb3J0IikKU2lnbmVkLW9mZi1ieTogUm9iaW4gVmFuIEVzY2ggPHJvYmluQHJvYmNv
bnNvbC5jb20+Ci0tLQotLS0gYS90b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9ydW5fa3NlbGZ0ZXN0
LnNoCisrKyBiL3Rvb2xzL3Rlc3Rpbmcvc2VsZnRlc3RzL3J1bl9rc2VsZnRlc3Quc2gKQEAgLTIz
LDYgKzIzLDcgQEAKIFVzYWdlOiAkMCBbT1BUSU9OU10KICAgLXMgfCAtLXN1bW1hcnkJCVByaW50
IHN1bW1hcnkgd2l0aCBkZXRhaWxlZCBsb2cgaW4gb3V0cHV0LmxvZyAoY29uZmxpY3Qgd2l0aCAt
cCkKICAgLXAgfCAtLXBlci10ZXN0LWxvZyBbRElSXQlQcmludCB0ZXN0IGxvZyBpbiAvdG1wIG9y
IERJUiB3aXRoIGVhY2ggdGVzdCBuYW1lIChjb25mbGljdCB3aXRoIC1zKQorCQkJCUNvbGxpZGlu
ZyBuYW1lcyB1c2UgY29sbGVjdGlvbjp0ZXN0ICgvIGJlY29tZXMgOikKICAgLXQgfCAtLXRlc3Qg
Q09MTEVDVElPTjpURVNUCVJ1biBURVNUIGZyb20gQ09MTEVDVElPTgogICAtUyB8IC0tc2tpcCBD
T0xMRUNUSU9OOlRFU1QJU2tpcCBURVNUIGZyb20gQ09MTEVDVElPTgogICAtYyB8IC0tY29sbGVj
dGlvbiBDT0xMRUNUSU9OCVJ1biBhbGwgdGVzdHMgZnJvbSBDT0xMRUNUSU9OCkBAIC0xMTAsNiAr
MTExLDEyIEBACiAJZXNhYwogZG9uZQogCisjIFVzZSB0aGUgZnVsbCBpbnN0YWxsZWQgbGlzdCB0
byBrZWVwIGxvZyBuYW1lcyBzdGFibGUgYWNyb3NzIGZpbHRlcnMuCitpZiBbIC1uICIkcGVyX3Rl
c3RfbG9nZ2luZyIgXTsgdGhlbgorCXBlcl90ZXN0X2xvZ19kdXBsaWNhdGVzPSQocHJpbnRmICcl
c1xuJyAiJGF2YWlsYWJsZSIgfAorCQkJCSAgY3V0IC1kOiAtZjIgfCBMQ19BTEw9QyBzb3J0IHwg
dW5pcSAtZCkKK2ZpCisKICMgQWRkIGFsbCBzZWxlY3RlZCBjb2xsZWN0aW9ucyB0byB0aGUgZXhw
bGljaXQgdGVzdCBsaXN0LgogaWYgWyAtbiAiJENPTExFQ1RJT05TIiBdOyB0aGVuCiAJZm9yIGNv
bGxlY3Rpb24gaW4gJENPTExFQ1RJT05TIDsgZG8KLS0tIGEvdG9vbHMvdGVzdGluZy9zZWxmdGVz
dHMva3NlbGZ0ZXN0L3J1bm5lci5zaAorKysgYi90b29scy90ZXN0aW5nL3NlbGZ0ZXN0cy9rc2Vs
ZnRlc3QvcnVubmVyLnNoCkBAIC0xNiw2ICsxNiw3IEBACiBleHBvcnQgbG9nZmlsZT0vZGV2L3N0
ZG91dAogZXhwb3J0IHBlcl90ZXN0X2xvZ2dpbmc9CiBleHBvcnQgcGVyX3Rlc3RfbG9nX2Rpcj0v
dG1wCitwZXJfdGVzdF9sb2dfZHVwbGljYXRlcz0KIGV4cG9ydCBSVU5fSU5fTkVUTlM9CiAKICMg
RGVmYXVsdHMgZm9yICJzZXR0aW5ncyIgZmlsZSBmaWVsZHM6CkBAIC0yMDAsMTMgKzIwMSwyMCBA
QAogcnVuX21hbnkoKQogewogCURJUj0iJHtQV0QjJHtCQVNFX0RJUn0vfSIKLQlsb2NhbCByYwor
CWxvY2FsIHJjIGR1cGxpY2F0ZSBjb2xsZWN0aW9uCiAJcGlkcz0KIAogCWZvciBURVNUIGluICIk
QCI7IGRvCiAJCUJBU0VOQU1FX1RFU1Q9JChiYXNlbmFtZSAkVEVTVCkKIAkJaWYgWyAtbiAiJHBl
cl90ZXN0X2xvZ2dpbmciIF07IHRoZW4KIAkJCWxvZ2ZpbGU9IiRwZXJfdGVzdF9sb2dfZGlyLyRC
QVNFTkFNRV9URVNUIgorCQkJZm9yIGR1cGxpY2F0ZSBpbiAkcGVyX3Rlc3RfbG9nX2R1cGxpY2F0
ZXM7IGRvCisJCQkJWyAiJGR1cGxpY2F0ZSIgPSAiJEJBU0VOQU1FX1RFU1QiIF0gfHwgY29udGlu
dWUKKwkJCQkjIENvbG9ucyBhbHJlYWR5IHNlcGFyYXRlIG5hbWVzIGluIHRoZSB0ZXN0IGxpc3Qu
CisJCQkJY29sbGVjdGlvbj0kKHByaW50ZiAnJXMnICIkRElSIiB8IHNlZCAnc3wvfDp8ZycpCisJ
CQkJbG9nZmlsZT0iJHBlcl90ZXN0X2xvZ19kaXIvJGNvbGxlY3Rpb246JEJBU0VOQU1FX1RFU1Qi
CisJCQkJYnJlYWsKKwkJCWRvbmUKIAkJCWNhdCAvZGV2L251bGwgPiAiJGxvZ2ZpbGUiCiAJCWZp
CiAJCWlmIFsgLW4gIiRSVU5fSU5fTkVUTlMiIF07IHRoZW4K
--0000000000008e028f0663ebeda7--
